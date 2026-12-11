Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982788;
	b=5glOcNeZPJ+R5JAPqFihiQnl2owArLPGvEpO7sQGmlyBFeQ7nDFWPRBkbFKgcKPeo5fO
	 LRwLlzXWDQO83yMbpVPsZH7+foEuFzRw5vVJrAqUb2fzjra8zmqPSmShcxR6Jsw6avfEw
	 WMvHG1V4KqQqbmU19W5UmQ6r2aDcM+DN7nGW7jCipOty7zd0mtuOYAwmhO3Uxk72Vvd8o
	 zN+kUNPNgRR3Y6fMKUqI6+3nfND4Q5MrD/5VEc+cWIYM/YfNDFSOw9pVaKUS7ISiMWVXo
	 Ou7jfTr5J9T4pkcxXpM1w8L/161uMr2RYISg5igDibZY8Rnm7vgH3oo+kTbHEaRd0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
	b=dQ/XfGht+U4trkYyBZ9gkQe9U58eBzhO7TZxxCtxQpsA0Y2lNCPeiM4u1yH49i7WRnLl
	 qUqK8H2L1J2Zs1vY4zdNIWCMVetFoA3Za/ZuWgPZFckSPNXYDwXIsSKgN++9cB+7sFx31
	 iD4Kplagw0Sh6M+qIKfBTSVA7Shq4+VdSyXpRX19pHXwm4SaQPX6U6nNaezXrF0GuMz7b
	 MkW3uiarcIc5llMzdjqLPOZWP+R6Qjd7ZYnrOt9fBq8vvPBNRjh2jIOSxZwqcCJv4RRJa
	 cGkzGVU3/X/tRctN2CnPZv5B3gx/UIcdTLvx098L/tbP8tY7gEqn80cBq9d8rLkUZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3205606A685
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3205606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDuK3115250
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=; b=hmcRmlcRMukPYS8J
	m1Up2z3mYCp0i/7sSCDwUA49LXUykHdlOmO8QCbEWYqRU2XMbAsPbLN9cF71T0aP
	Bjz2cCfIw/mEWMIji6M16OJFqSDfJKbYz56slKExfttpXalv7cH8wflJH6zOKc82
	ldhtLM9XHG1U9I/XgHGBUDMw/Jj42AC6FAor3O60rBAlCY5qw/DuafDgI9nVW8OW
	rlyBBG/i3+JjFRabqaBouOF0vUbk3iDXH40Vvr30xRrvo4CjKjrFF7FewPfgFuoJ
	oMc3hRGoc/vH5HxIV7Uw0frW7qXn5LTSpjdFke+JsQf5+ApxjipMEeKexPH4jj/P
	24/F9w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjfxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 09:53:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so2458471cf.2
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 01:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982786; x=1797587586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=bIIpXPXqJgRIDB/YYlMJR5kB7zO4q+4psIGY8n2mwNUry9p7Udevi4J6lnDWMG+4CS
         W7YYU5oHg93AfKaP47wXwKQSHESDujqsFvhlTPgn4w5pRlE9KYCrXKCPmHMOIpyNgkT0
         HqCLwJXskgt9x4hLTKqlRQVbq411irirSj9gEV6/e+UuFYqP/tIwkPxUhJAvRctFo8jk
         IEp0JRBrjERjESs3T3rB2mpv1tTL1B6nh1y2HGJLUPcUOSwgZshSMAtPIOSSfw1hZ/rz
         CBEbg4BgzX/QRlALok4cXhnZvo8sRfsLZeZ8nb7zfkXFKUxZfJhDbtPb6BdcgMUgs4Xv
         MTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982786; x=1797587586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=HJ88aK7r0QUnmXyrrPxrwj2emCgr/FkVEDKkc4nvfRU3OEHLfXP9K4zqYel/oXRCHn
         bDCh0lLnouuihiyOQOhHi3fSU+w3KS/3CNY5/YvcvOqMRAMR2x6VvpkVA9S4V8cPOgfA
         AYx1dLHiYsr/pjmZKQSZ7UIVhHLnBNZmzM0wYpKSNCUO3hdT4RxFFOAFThM847gHQRVz
         ibDUi+n6kJFufkqJ2EOoEIwNtu5+EELz7y8INGrLtAqBnSUNc7KWFGdapPKsTeGZ95Of
         3t3TQL3RJPRQaOPF6/m+MU37UanOOzzRlvzbeLjDFRWux6pTq4glNB3q8zzfYBg5s+kF
         LCLQ==
X-Forwarded-Encrypted: i=1; AL+hErF/qfDtWtX1FB9+DTwd16Lsb5SmQuTEyoGoZ87QC0URg7ogC4dB2qr1drZWlsR6znFmbKwTbI1tYgwwNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/c+J2HktK9fp7InPko0iRgG8ml+r/tryGrQltcfiSEt6+zG3Pw
	rcFvfx4AeUMydXt8s3nDJLMi6Qj3q7RsR0cNcMCiRSmrLxdjZR4ZYYUuumaawHg3YXnx25M62Gm
	zyWji3biJUXfHXZTuuzmD3LiGpJoHkqosYid/+I5YNkYgx0/L0XR1GDIXEvPTxF9VCg==
X-Gm-Gg: AZFdTZegkq2bLpILa6KgA5+0xMJJq7KHv1z+4ygv0gQI9vmJZPj9EWQATAmGgR8fZfU
	ILfFdv5xlYYt56D95Pok7afXDHOnIXD8OjHpXbL6HI7XFSOG7un8P7f4y4fr0tRRfe8Jq1DVbTl
	7e2Pv4zzEoWCqxsS+Trvh/Cr+7JPSjSDIc9ypONVtsrmDyz9877aQI/kvGva/KNdRX4+jPQw+69
	73OyLXOd3JjaUU+pu8LeyTR1rGJW00txKjLu2c99IIYn+Cgh+7IZP9kapExItopviXeV6jjxoVy
	qCtl7hA8f+Xhhsab97PeTeE7YaXDi9Mze411CJaePZiYTkGu/IHZ4suDMdiS2H7MqLEYJrtSYTn
	Pko7eX9DY3Qu+6Sx+py2K8ts5hSfTzph0AOgGSTzfjILndKF3Tz6FXk1LIodE+EDqsirHZL8=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6275321cf.5.1796982786170;
        Fri, 11 Dec 2026 01:53:06 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6274981cf.5.1796982785553;
        Fri, 11 Dec 2026 01:53:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm62700766b.33.2026.12.11.01.53.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:53:04 -0800 (PST)
Message-ID: <2b8e0d46-031e-48ef-a9d3-0be13ba0385e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:53:02 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sm8250-lg-timelm: enable USB
 Type-C
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX/XWAGv/fM1Za
 G7/A1rwsksbI8bnSSD5DzUnbmjB6n4dtGX7V6Wpc+qS+X9KMvfufPOpecC/2oMDPgwj0BBOyPoc
 fgojvN3J9pP2W/wpw3LOuRmLL9WVWk/942nxn0r42wWunrii8XUyVyDcYM3uHANw75dMXhEkj9m
 R/KxWox2x/LmVNOvs8lFR27O0+WudvDVRyyiO441Cg5lHNyyQCWn4yGYwXmnbGNEHmawq8VlDIa
 w3fn0OPpJIiU2YXsueRwnkL3jofCYPECH2Q0ZHIpVHIfTmAK+z9sx6SATmkXKmlhi+5kvSViLAX
 ZGr9oTc6d0nT+pq+ohKlN3ieEIxGZ6uLlHZqhZomsiXEqEDyBKmuHzaI0X2a4i1Cn76DqCq8Tu9
 UmxxoxPyjU2XD7R10r80YxGKSDCDpo3wCy5e6OCUWJ4/8JQaD+0AxznEgUSMCkMDhYvjqDtHpLn
 0yMaM338oPqUYJBhy4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXx+n+C3POXrT8
 Cd41Bd8LFjBklU8eQ67FSeVuPpHxl4US8+Xs/OeKQCsIH2K9xDRnuXnCXl3c8+vGj9i8Tl8G/AP
 Y+EcfO02a+sikzJfqqQiG/8tDcfTKyg=
X-Proofpoint-ORIG-GUID: p402UpGinwowJgnrt3I_VA-xC5c0EmqH
X-Proofpoint-GUID: p402UpGinwowJgnrt3I_VA-xC5c0EmqH
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bc802 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=q4xH9G2NSYfFoaas9PUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable the PM8150B Type-C controller in sink mode with PDO_VAR up to
> 9V/3A, and connect the OF graph endpoints for USB DWC3 and SuperSpeed
> QMP PHY orientation switching.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index be5b894b677bb..12ca5ea921fff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -10,6 +10,7 @@
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8250.dtsi"
>  #include "pm8150.dtsi"
>  #include "pm8150b.dtsi"
> @@ -556,6 +557,45 @@ volume_down_state: volume-down-state {
>  	};
>  };
>  
> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "sink";
> +		data-role = "device";

I'dve expected "dual" for both power and data roles

Konrad
