Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998017;
	b=bp14BF6h80MsYHe1LoRz3+fKeQKSGBWuBofGDXYOIr/noMiyR0qMjpN4ozxcYPz+SX/n
	 RwkK/7YV3pazEuihxeiAXYvbROWs7ckoTVUHJwAc+Pk/KMT8I8Yc9rIG/QMEYF8k5MPmQ
	 hzhlOKoVhpQNs6+uw/cYTYMooWG4d60/sXHaekWJUTvP3dsOU8Sf2P1sB6/m5J3mP/lZ1
	 qjcDS7ak+YH0ynOCH5ul7SXY7CzkX/Q7uoO5QUbKpT7dJpvcHhPloosfmvUsKLOAGfrRa
	 53rCoTwk3moJPOaR4uDzRTE5e36NUgMw1vt5+ZV4jL19MjIYYE6AdamWe6SJHPtcpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
	b=wTRTWP5J6POnKpLGejOwZOnMs80aEsci3lqJoJXoBpHAB4poV+237oBHfeTG3nf8boH8
	 BQXRKLutQgPnps9ecfiMOtfqBzLhGMDDWOsMlw3VtuF8xwC9yzTToz5qK9We1FWMEHd2V
	 q/4Oio/bsf92r1/lA+tSY0Fg1a/WY7/6rfEcL5CQprgJh6Wgr5NZqV/WUEYXAVGYEU7PZ
	 yPdvGuV9tDzKTUFGr+pqPDnjlpoGytLh3851wOkiFb6EZcRcAT49ogfq/ErOb/8XDMKwm
	 uyKTQ0p6gyKnbEevdiba+UGMxBW7ypH1oxvKNERpWdICFF/L0NCSv3DGe/2qZ5xc0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/M5eiIh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2C4606A329
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/M5eiIh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pR6X3405953
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=; b=DCzJ1+SEl03VFKTJ
	xovgsMKK8HbDvqHvirHf8p609C1uQmoPcFrvcxD8gwzIw6jsHnx7YgV6b0Ly3pHA
	0+AU6ll3zDnMmiuaRLKmEtJc4mmkod6656i2qpXEMiGZNnYl0RiwxnFqYVRz4tDc
	LH4YFANV+r/XGzzOoHq8x4QIhZ6sUtcfDPGDXo+RtoB8Fqpm6V+LR6nBbZS/BsZq
	6fqAVnB7ILy8zXGp/iEo8vGPWHDmNaa1Xw0FQUWJl/PMdl4sFnu+WEy7pN9cH6yW
	IwHlmn/iXUSwNuqQZUSAiT1iX/AQwIFyIy5MFIylmFR5ye3InJgMpQUGHP4JNVTM
	2ST+Cw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbashw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca26a454so37314137.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 06:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998012; x=1797602812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=Y/M5eiIhDwvJCdPKZ857innBH9DmUFLM1BLVRnXPxRBDKPhfosPhtsQBmwl6RuoZD8
         IgjtzNckNlRaFiwrgofz9XHnrsVH3l7S/HEiaRIBH1qSw2Ds3Vvb/c8S/spLtCQ/Vdoo
         WKWnJct4R/2sXzY3zFiXISQ5pPRnHJUTkZjBcTmPgHuGfpt9m20J/JoT1YvIpHPKo4PQ
         YSCkp9W283y8NTQxLV1lrGYejNxLHi65CZbs4cjSajK4u0iAiNyOTrwPJt/9HCJrKsx2
         UvH4PCNYZ3Hz3C8trvRm1Mpt+qT1ecZDVsdR+ASX4bRTCBuOy4CQSgdCU4Q9v4U5GXzO
         Ir9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998012; x=1797602812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=gcJY4m1eIlWi/0ntSFh2qFtkXLZpIB8PRQ52EkfENwThgEq4KafYejMiOW6E98vFFv
         0DyfscNVKnEBm0Jdo64LGXeDNKwXVPpAVjF4nFQdfdTvH+c79ke15C2cJ8bri2E4lN18
         Rprtx6gaCsapHGjM5JzmssErsgAuy35fym6seup3H8y7bx1R/fo4zyW4Hjo/1ChB5JQj
         udZQ9RCvQu60ZGw5BgSHy/Pnb3xzEoZ2VRRPMSUAarBKofADsNk+4gUB0VJiQeyd6SUR
         ZP5YNr+koeX1bf0ZbuOALC2g20a7rw5vJgkzjk80JLgjdu4GwHnMApIBosDQOCTm9pxU
         NuMw==
X-Forwarded-Encrypted: i=1; AL+hErEeu8qP5KNpuC9ZPgvIpBj0zaXn/AFA7SmOf8djOAPfY02M2tvCTgH8ql/HYJfJZg7+hcV9R7lTm/pWGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFD1b2gEUI8IvghHZum3d1yCT+VG5tbSdfa3SXTx6JBu1cP6oYC
	HcBCE2axn7218fD0q3iVVXgtMh1SqCZdxDY050b1UoSwKD3G8DqQJm0huSNk2LJLAiCqbn5mQw4
	mC5A35X/5T8yBQgwc2JfJAWFSe+hqzO0OEgvJq2gMWPuvxqf83BDe01Ub7jYsYPrl/Q==
X-Gm-Gg: AZFdTZey1sAQgaZTEOp2V7X/5SUT+V5hyzlvytF5dXSgJgbn0qatrCVa8hbAlDxd5Z2
	3xzLz5jnEq4Y4vvrxGuzPyoLaMa9AKLsI48RzBmLxNYhmhulvA1gj1055o7EmXWk5US5pSiz7zq
	nRGLi7d49mYXjtFYN9LkavUCc2D4r10vtYrmmagJD03V4Vd7GxjF7kv0+SWGiVjfZo1wyxpUTe/
	A1uyFte/Hy8ou+ZA9UmEQAInlLjH/pL6ltYdHeAHD9xfYBsdgs3tLUZ/zG1tdW6odsHgPziomOh
	elqy8pZl7K77rcZQ7tqx2M1HINqsjbeNsMmMUAye7zcqAwJiCXh0cY1tAPddubMiR9Xnq78O07M
	xvmhVvKQ8Wk7SaC0F2ne1bNhks23OcqlY20hy+EzXYgEtC7aJ/Ay2YG1ak9xchSyzjj4UFvQ=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027969e0c.5.1796998012205;
        Fri, 11 Dec 2026 06:06:52 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027879e0c.5.1796998011465;
        Fri, 11 Dec 2026 06:06:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae72bsm85251166b.51.2026.12.11.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:50 -0800 (PST)
Message-ID: <19cd05c9-f7f1-4292-8239-68e87ffa20bb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:48 +0100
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
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250-lg-timelm: add SW42902
 touchscreen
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
 <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: G2LySbb7JYtN_WGiVgX-dshXPZcylU5I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX9lvkunT6pSHF
 FKtVi0VpkQyzH5fITqN0keQBoUixP9ZDeiwVn11ZpM1tAYGYglCcqWwvhbC6X5zW5t/Wxx5M+rU
 mwALp0hp6KorvqN9BedOOocsAwbOR6qdMTv/To7XFrmlO4UoVwhtfxtr/AMeKtAIQQPrl9hvGw1
 qsX6jQdo1pRbzlmFydtNNckdURzVWzW8EtGKb+/P2fTqnKD4fpmBjfwRtbyE0JLhY4SlAZP1gtm
 WkVmoPGAwZusUwl1BWwk2fDnEFDU/AYiLZhj8Lo6eX+VbT4MaXHpWvyKPj8xvTyCESaw0nECNbj
 WWQFpDdNgV8G11aPI0ON7aUmjGT2sL2byXg3QibynnOpeEuUyi/JkAMdHfrh4+SHQc3KUEUrZZf
 XumcGt264mYQUTIhbToev4fGBeaQzBUMbsLfUdkAVMsIPOSdb+/16Y41huHUhkpc5lPqLz2YJWn
 9PDEbvRp0A8eBfmO4ag==
X-Proofpoint-GUID: G2LySbb7JYtN_WGiVgX-dshXPZcylU5I
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c037d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=Y8ln4-QtFXwO-0fGEvMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXyEs4A/d5NdXs
 5FrMcebnat+qTCWR5iOjdw4KrloXX+YeCYDdS4kov/o5IbbR21T3+jcAqJy+GRs98m4TaptehT6
 Q/opff+TZBHarndn7owop+Uv60H4YZ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the SW42902 touchscreen on GENI I2C13 with its interrupt,
> reset, regulator supplies, pinctrl, and native 1080x2460 touch area.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

>  &apps_rsc {
> @@ -461,6 +479,29 @@ zap-shader {
>  	};
>  };
>  
> +&i2c13 {
> +	status = "okay";

Keep status last, please, with a \n before it


> +	clock-frequency = <400000>;
> +
> +	touchscreen@48 {
> +		compatible = "lg,sw42902";
> +		reg = <0x48>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <39 IRQ_TYPE_LEVEL_LOW>;

interrupts-extended = <&tlmm 39 IRQ...>

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&ts_int_default>;

property-n
property-names

in this order, please

otherwise I think this lg

Konrad
