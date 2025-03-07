import {PageContainer} from '@ant-design/pro-components';

import React, {useEffect, useState, useRef} from 'react';

import {Descriptions, Avatar, Card, message, Divider, Button, Space, Form, Input, Upload} from "antd"
import {
  getLoginUserUsingGet,
  refreshAccessKeyUsingPost,
  updateUserUsingPost
} from "@/services/api-backend/userController";
import styles from './index.less';
import {RedoOutlined, CopyTwoTone, PlusOutlined} from '@ant-design/icons';

const {Meta} = Card;
/**
 * 主页
 * @constructor
 */
const UserCenter: React.FC = () => {
  const [loading, setLoading] = useState(false);
  const [data, setData] = useState<API.UserVO>()
  const [formRef] = Form.useForm();
  const loadData = async () => {
    setLoading(true)
    const res = await getLoginUserUsingGet()
    try {
      if (res?.data) {
        setData(res.data)
        if (formRef) {
          formRef.setFieldsValue({
            userName: res?.data.userName,
            // userAvatar: [data?.userAvatar],
            // fileList: [data?.userAvatar]
          })
        }
      }
    } catch (e) {
      message.error('删除失败.' + e.message);
    } finally {
      setLoading(false)
    }
  };
  const refreshAccessKey = async () => {
    setLoading(true)
    const res = await refreshAccessKeyUsingPost();
    try {
      if (res?.data) {
        setData({
          ...data,
          accessKey: res?.data
        })
        message.success('签名更新成功')
      }
    } catch (e) {
      message.error('更新失败.' + e.message);
    } finally {
      setLoading(false)

    }
  }
  const updateClick = async (values) => {
    if (!data) {
      return
    }
    setLoading(true)
    const res = await updateUserUsingPost({
      id: data?.id,
      ...values
    })
    console.log(res)
    try {
      if (res?.data) {
        loadData()
        message.success('签名更新成功')
      }
    } catch (e) {
      message.error('更新失败.' + e.message);
    } finally {
      setLoading(false)
    }
  }
  useEffect(() => {
    loadData();


  }, []);
  return (
    <PageContainer title={'个人中心'} loading={loading}>
      <Space direction="vertical" size="middle" style={{display: 'flex'}}>
        <Card title="个人设置">
          <Form
            labelCol={{span: 4}}
            wrapperCol={{span: 14}}
            layout="horizontal"
            style={{maxWidth: 600}}
            autoComplete="off"
            labelAlign={"left"}
            // ref={formRef}
            form={formRef}
            onFinish={updateClick}
          >
            <Form.Item
              name="userName"
              label="昵称"
              required={false}
              rules={[
                {
                  required: true,
                  message: "昵称不能为空"
                },
                {whitespace: true}]}>
              <Input allowClear={true}/>
            </Form.Item>
            <Form.Item label="头像" valuePropName="fileList">
              <Upload maxCount={1} name="userAvatar" action="/upload.do" listType="picture-card">
                <button style={{border: 0, background: 'none'}} type="button">
                  <PlusOutlined/>
                </button>
              </Upload>
            </Form.Item>
            <Form.Item wrapperCol={{offset: 4, span: 16}}>
              <Button type="primary" htmlType="submit">
                修改
              </Button>
            </Form.Item>
          </Form>
        </Card>
        <Card title="签名(调用接口的凭证)"
              extra={<Button onClick={refreshAccessKey} icon={< RedoOutlined/>}>重新生成</Button>}>
          {data ? (
            <Descriptions column={1}>
              <Descriptions.Item label="accessKey">  {data?.accessKey} <CopyTwoTone onClick={() => {
                navigator.clipboard.writeText(data?.accessKey)
              }} style={{marginLeft: 10}}/> </Descriptions.Item>
            </Descriptions>
          ) : (
            <></>
          )}

        </Card>
      </Space>
    </PageContainer>
  );
};

export default UserCenter;
