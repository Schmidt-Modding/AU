window.addEventListener("message", function(event){
    if(event.data.action === "show"){
        document.body.style.display = "block"
        let d = event.data.data

        for (let key in d){
            if(document.getElementById(key)){
                document.getElementById(key).innerText = d[key]
            }
        }
    }
})

document.getElementById("close").onclick = function(){
    fetch(`https://${GetParentResourceName()}/close`,{
        method:"POST"
    })
    document.body.style.display = "none"
}