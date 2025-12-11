const base = {
    get() {
        return {
            url : "http://localhost:8080/springboothneq2109/",
            name: "springboothneq2109",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/springboothneq2109/front/h5/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "基于Android的智慧旅游平台设计与实现"
        } 
    }
}
export default base
