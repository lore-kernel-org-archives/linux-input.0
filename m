Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998075;
	b=B+73E7QJ9MdStjd8izmp0W1HPGoAqIn3LZe5uFA4Ohf6dMXGi+MEtCdh7MqcPCk3n3Uf
	 vASPF4sqESDTrnrquFoXKHkyHmSBkxKEQ91NqJKu4SWes+t2xM4RvQA64+vNI+tRL5Phr
	 bvWnLISNjj5wuzqkqj89ONYx0wSdQn5t9eiltRSa57H2zsUaux1VYLHlBWzClOfENxLVe
	 RzDAZGnBHCOXph6kMirX5xeL3HfFi9bJYFC/3Fa2/VcQEL5dqEacka2eskYOplXGVxEls
	 MLyhSaPOgbdWZMNKc7XPfe4MQLV3lnfoXloZimB0quur+TByPorEJl1MJficHegsFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
	b=usOldF/KQn1LyhbrQ8DPsQUGifr3b9jsu3iRWQb9fkvStBATQih/liIKhSJ4nuojFQe5
	 ShT7OWWimMsW2mCFwAkj4sijHflZDpceJccHh4kybhqhWYAwORzMApcj864jrJfFGZWbP
	 Fkdfeb+Ilbi3b6MKQ0mT53jVuVZNw7FSlvYlsk33XK3EbhesEAMhtODtHlJs71iKwJ5qY
	 RSKi2EPOl9D3NMOUqSk1xOX726hQLAGt1jb6NlqOsZBsJrISDE2yk2DBEfheY4FVTlKa5
	 b9aqrS0dqKF8higdnlUoAwXZFrII1MDdvvcHOtw59vFU/h+LjxZvlPShviwB/KVmYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DpBaM/ZN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478AE606A32D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DpBaM/ZN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSwJ3405983
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=; b=iwPzOWkGZ1/uRUCg
	FGJ/Dmu8DBkRx6JeoafrkTA1bIuMmlmBlkTRqZp/YmjRub0Zm83/1TY4JlYpYz6u
	Z19VJ+LqjV5ofTTlpqrTZSo5x8ovY6+EHmUrGqMLpTebXI1D0+7nxxiEvGAWj/D8
	EnrJyHa77RsEPClF4khpMYQJ/9Bp49DJdw6Tbs9zZgWCJ24cQg9GITZelLfp/Wz6
	pFr+RlQysVPxS+G0Ilp2i/Bbo5CNnB3PTC4YonyCWxv+1yLihOu9wkO2LDxSmi4B
	3fqO+3FYeeShAa5JbXCtIytL3poDkOBrtWNsrKtCH0eWZNGvTENx7zVJisFPcr+W
	BYPdbg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbasnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso3056921cf.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 06:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998073; x=1797602873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=DpBaM/ZNIWrtWqQVbcnFviw8rxdN+pZAYQVDqU0tvTFZZb240AuZuWvVOQEFSjzfQP
         bmAF9aZPVSvppBd09fpwUbk+0RQYROkGvhaXjrhgNPHyOdNFSipcgWZpg/xWGP10umxy
         aAcJvwW3KozyQ22kkNxxHxBZc4teKvkLi3zvsav4yZMCsLLNbjvMtVk2mEpAyqLgEfd/
         WvGIqGJJv2hPd7GQmZqoGeaJnSBwMc13t6rwT458AmYPjSQUrPSxVprU56zNsOxzB64D
         cQdBKEAWuA+vGsDkBTF4PczcYZazgahRFwVYiP0Baulg4xuApzg5unkvA+5aJUbo6zr3
         9C1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998073; x=1797602873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=MlHyDIkwThIub/5Oy0nvzMOpAOKsrJjOhYxmzJH7tMPxWvjzSv3fCVP6kIpXqdrxHY
         kxKh2QizHLCtKfAYuUZgQLk4dkQaiZHyAUdHQMeV0LBcMaIsfbes3MfCezXKvj5rDECt
         YiobGai68dLuqwbioufxHtljypGeJfxrTKDw2RbE6YdKQ4iwFZ0GKS7OfrBk1N7CsfYW
         6hFeUWYf74QPtSuxC/H1BQHGtLZd3+TknuHdiQA2cIqZ6n4o2duwOsdhiBKKNEaoQZmi
         oONk4IUVbptlpFm7eKz8KiC3oy6Hc8LgumFcZjn6t+s1ZZPTDI7BXjqGQw+4WWmCPv2E
         2qBQ==
X-Forwarded-Encrypted: i=1; AL+hErFrjEuq7xT5qoZrcSxlHNGHfEjV2o1+2KsHrqUCKVtmcDKBG2B0ME9pcSIJXETk2o10gxb/tkduCtVxHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+eaxx7g+EmvWYUIGoeMugbnpnYpqR7r6QISU2ernBiTl4vUxGx
	XlopQCgt2CMSJd1j/MfN6zBqzkdPV6MyzxhHmmR99e50zBlSWU6N7Lgb6Ok3cCzUoyzZ/Z1Aip1
	4v989/AoLVZ+1nOK0NoptoehjP/HEE5fGmGThf7ZiFW6UBlzC45vuKqlIDnb3EMkDz6gxE1lnOQ
	==
X-Gm-Gg: AZFdTZf1Bl/kXm4DyCh8GGbDN8u2HeZJOqER6rwk3lfHi9EYk4Dxv0+oW7mhth8iqsf
	ZhQpZ/8SZy7yygLk7B93n0S3nCvbg35FV9COJq0VzG1nj5N6elIA7jsj/HVo+1mSwz2CyMH6biD
	LR2sMieLoJ3WmTwzqweBu75JaD6gzgQE3R7HYT4j6ORzwLjjwXHfa8VvoM4l1EvI9jANix9c/ma
	f6ko9IeufwnaYFukzbwBzTq6JWVVT5u0dtWN1GkrdqWHg26LKguEMVMzqpMPC3hygB3uNivyF2q
	KSHh+wL14lJgh8pI1+P1hyA4YEBB+8zseofyLHIJpLCjm1CbJEaDBC5nU3OUMKAMksAllklIYYk
	NteFzGKeJYZv3IOs3AW86VMBhsSHfTQaA7iYIbGtawq7ssYi/nZOMLNoIyhbNccUOmh0zfR4=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983931cf.4.1796998073273;
        Fri, 11 Dec 2026 06:07:53 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983201cf.4.1796998072523;
        Fri, 11 Dec 2026 06:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm87333966b.29.2026.12.11.06.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <d7ed41fc-44d6-4cac-958d-5a6e2bf0ca0d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:48 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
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
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: FrOi_E7CbDvFM8pgaAXXZOrzxh7U-qqK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/d1Y8TjXxDN1
 PSAPZFtmyFdUXpkZY4yLwJ5twkzC0hzDgJYncFMtivwGwiq6Nxwn2IdiD67AZ/odj8LhfVX6xLn
 mCN50tU2zDHOEJx/pzp8/gyCkLk4oIdyeDpjr4vDauqHvSjwUKPvOy/EZYpgzy2YuTkNHO3TrAu
 qKoFcqIxcb/SmtilrutpBxUrpeY4/b87kadX8CvbOB4eiNgCoOcBpWHt7MfKxDUygNpxMxdJKaz
 IL7lhTphoZzR3WYaEDah0Mx1YTyg6w1L5FBEj//4JSDooS+3jOL2QIT7dLYlqSGJjWnFcL2v1UD
 Rwwv5iFBLjqepWDTRJvBg03kU0wCCpYebf/MlYEI0KlK2/hXHTGI+91w/CVBHLmm9PZSl5sbQWN
 kve0gI663Pxn4UVu9QJaJ1G3gRMgK+vdrrtFecWbQppXgEEcpgjwoZ3P7vYY+Ki6TFXZXHd8V3R
 hBKb+5AIRs6wSo/ViPg==
X-Proofpoint-GUID: FrOi_E7CbDvFM8pgaAXXZOrzxh7U-qqK
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c03ba cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7dOWfmadPcQi
 0rsUcOBXK7siue+06DnHm7FoJZQTpwJNqMgug0TMZmEaZLu3vzWAVgRt8LV6IRkwMhsmHm5pY8w
 d5m0GG7pSMEPVh3DyFdks1C4QDvHNaw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 92 +++++++++++++++++++
>  1 file changed, 92 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index 12ca5ea921fff..3356099696a5e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -67,6 +67,67 @@ key-assistant {
>  		};
>  	};
>  
> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&bt_en_state>, <&wlan_en_state>;

Please match the property order of the pmu in glymur-crd.dtsi

Konrad
