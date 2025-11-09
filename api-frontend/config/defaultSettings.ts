import {ProLayoutProps} from '@ant-design/pro-components';

/**
 * @name
 */
const Settings: ProLayoutProps & {
  pwa?: boolean;
  logo?: string;
} = {
  navTheme: 'light',
  // 拂晓蓝
  colorPrimary: '#1890ff',
  layout: 'top',
  contentWidth: 'Fixed',
  fixedHeader: true,
  fixSiderbar: true,
  "colorPrimary": "#1677FF",
  "splitMenus": false,
  colorWeak: false,
  title: 'API 开发接口平台',
  pwa: true,
  logo: 'https://img.88icon.com/download/jpg/20200917/b356eecbd7466587f2e405572bab885c_512_512.jpg!bg',
  iconfontUrl: '',
  token: {
    // 参见ts声明，demo 见文档，通过token 修改样式
    //https://procomponents.ant.design/components/layout#%E9%80%9A%E8%BF%87-token-%E4%BF%AE%E6%94%B9%E6%A0%B7%E5%BC%8F
  },


};

export default Settings;
