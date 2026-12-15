Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325904;
	b=ws/N5z4AAJdaexe4V5K3riCH3gaksowYVbOvy3RjYD5jrjlWNnlbZt/vn7xozd1WD/0y
	 0/WTCzAGimdHnGEGJEIayr8UeoW51KfPA27kJ8CxrVup7Un6ijV3bACGwBCMUHLbTxOuT
	 oJP7I7lwuHcUATEE+a/jXYJvKujyNU8jsQe7q0X7Th524v7cFH2BhzaxXmwPS8wc6aJH6
	 v9oDmzeDF0oGLPHOsl3IFTi9jf1L8dMSeaQ4rTSw1bkWz3oc2afhZ9di+BzRB3yT3otf+
	 2iJFkNVXkLrj9UQT0vXKzkvW/Os7PA+Wjc5Kk9JoL9PtmuMjsu1uGcLs0keDXbBSBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
	b=VWvq15DRC+ZLflIK/Jd/XN6P0pRmu9PSKuGklJUS6G3FWirDifTaML43P/hfB3NsfcAl
	 uDzd40wosi229h5x9GeHwcHI86/ZZe0arDibnGaV91QBweQd4CGP5eAuGqnnRGmH8ItL8
	 B810Q2xzSdS5Scy997kcZGfmdiOQRvjDHQYXgy7D6cHFtVxlv1NF5q+GM9G8zpTXraXkv
	 TzgH6pYpgEy2sE+K7cj1U5k36lyyde2s7GEbkDn3tEdsfUSpTRI3alLIJfoqvDly0ZFgD
	 1aUH4SASxiSwYhTFV+oc1bJA7OZPiLHKX+Msej+3lKJRtCQdKd66b4GgxZ1uv0N54OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A11606A321
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A11606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xt744029508
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=; b=pK0mlYSOAPOwljh+
	PxHgtJGQ3SdmYG1H7g66ISAo7DznufKWlk4ulhPs8dkdLviK/CdspmB4sMOpS5hk
	EbNUSuFGMWcctUziABfyj2LLSOq+IenbcFsZzqHg6CwmO7glKKvOTv/hglNDj0M0
	aQLcdlB3M4XYXQPt/vUaBtO/pQPzEqTQ98FBxxtFHwIlLJmU8j+jEi9Zn6UOZzN7
	fovjPlItUUgCdUMQmBE7JAJ+ODlTjAknIARMKr0FpOE/KDvN84HnAHZ4iDEJQAHX
	N2+todaVTuGWipP+Y0PV+vdTyahT8hyw+/wgOzflSVPbFc4mbxn1S9+vtMdJyBoN
	gUJ19g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08u79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so1037931cf.3
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 01:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325902; x=1797930702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=eb4beonH8rrMwEHd66oDr0t6vbZkHGNR8hmqxdqSWpG/C8pcABUa04rn6d2HE1jVd5
         bM/bR7Ly56Og+vHfrE2OrgHeykvIF0xQ7WugkoFaMuB1dK+gNIl2hdnFZP0vsvfuG75d
         cBA1cQWhVIoaSmKNON3ow5+iuoQGO+wBkyCpXIC/S/q0irpPkvc+52RvWHsmf+egXM4j
         XqL0qIZXjRL5WSbZH0EkjfX/NTU4rjdp0y84qkWyqGRHl1Uap1CGNexcov7vEPDlv+iw
         4LQFT3uqnZXZu7XAvPjjZpcDG/ykawlsR77tqhjqohnZdZa3Tb1AiSjfr2ciIyy3VhNF
         FpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325902; x=1797930702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=cJdYrJ4N+N8E/Rxtg+9uuJZz19eBihMNZeJxihktP0z45Ul3a1kVBuOeww8xtbE4v5
         o69ma/Vq9OA4hikoeVMbl2fyTcc1XqoFfXzlgMw978apwGAA/cQOJy2v8O4Ggdl1FTev
         on8yQOKVIfHR9xAabCfdfpFoykqtUTDeeeG2DSTCHuIPuZZHxW+2/yyLhtuFPhg1efgG
         bjKgtvO9crFKjMsiHpGmy6q3B89soOLV04iAUBhKWM4wh0rsQTM0ZVx12/1Y02C/02Q5
         9WZveQDij3bdSideB8FeWYYWVuXbkbFZuju0VBpiYOO7fb4W7C6R7rfT/RdFYvw4hx32
         nCPw==
X-Forwarded-Encrypted: i=1; AL+hErE9sB8oT+ODLxnIgPHlTl1MvaSzGX3mFfc3gz0Uny8nEtjo+mt+f1oL3bVR3dMUUhV5cD1hxy3OcAnMgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4oMuPPhKsq3hWP8WslXgaRNv7i+CKf2vDQ0VMvH3O51DZUihs
	50Gr+hXo4JaHaybLYn0O0g5gLdXN3eWPlKALSt3jxnjLSc7QCbY4IRfIOZoeNmTkHOkuSRI1Tn1
	FJKPaASnQLwQ+oT40/leOrM4dg3Ayrrke6vUOP7XShnYDcT/ShxVW24/zdhABP8hnJw==
X-Gm-Gg: AZFdTZesaTNchdGFQIRVi6pjENsYKnqZe9AzdeX2YsTKmZmqOlSKagzU0TTzcHIPCAa
	FkOlSXXF06A3MeWZfCJ9p1Y2+aOsjhmnlHCiiy+qlSKN4DEwSaNTAxwqYlUa+uxBVK3wB9pA8Bz
	o8WnOFzfEcF8MDgfEPdK7r+qq156edc19AX5HBeXP09sGLeuYmaEg51hLFCpA0juJL6Cv4IlddY
	TIoc5XH/LzqGiwWRRVvzcIxtx1s8GCjlDNpZViYdEJbFG5ZhLSlWcLR9bd6eGi2OSkfjjJSE2w9
	X8s6poNZmC9aCEh9obviIjJCgfhw75xL/RryAF9yXty6HeYHgjLf9aYZyq5jaFkFcEpgehFve4+
	MGuDPKScatGikxNYQibhWxgo9FvnoCUpPYq6k2XIRJYuop3M23FpDnUtTlqWWQguXfWEzI8s=
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450391cf.2.1797325902186;
        Tue, 15 Dec 2026 01:11:42 -0800 (PST)
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450041cf.2.1797325901534;
        Tue, 15 Dec 2026 01:11:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm493871a12.0.2026.12.15.01.11.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:11:40 -0800 (PST)
Message-ID: <95e5ed9f-e28f-4621-8dd2-375342e67616@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:11:37 +0100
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
Subject: Re: [PATCH v8 6/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
        dri-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX/n4yvlUDR+jf
 fFA+/XtvZjQtufillxZJhbvmog09dGhAGR19XTx1bjXFcpgXdb0SAc6yYniHq4p34K/qkvENQuR
 OTPyV0Kq9Ot/igFBuGZbEh3RXI36s/Ola5pe0LRNSxkcCpyvrLEMikoqsxwC0J98dgdO68Fa+K5
 j5sXfgbzxxrzCgrhJePS504uWeAeLO8BwC4KzA9AWMnaM5GyT1M0uACNV1N81lAQNu4bKWUnXca
 uaXDV4zEwHOc0yujzxmI6C70o9VO02vk2dBORf/h51y4qORF6pq4Ik/Aovq7b1VH/GGL0o453U6
 mooqUX9g7OeHKcMYIbh5ZF9+ByKdSpw0sbGkiZtiqoCv9YF/2DIOoxwCLze9Nspv4lHU4guBSho
 O/8aHXzxbpneDZ3/2d2Q2vZKj1KHqFyjgUa+CH9OOXzemyzTwBDqPlTOjSq/L4ZEFCy1p6HOtra
 WBAPgr7SDVh4RTgKzPA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21044f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=eIDo9fWw65TlsUhpDnQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX72kPTed3Kk9C
 W+9i7JTybYhJ+aEfq175ksBD4p3i1J8Wjw56npX5dKfc84bylz4pRFPXgxOfwEqsjo9Ih7cJYKp
 PxmI19Qg2zfRoqZKehfjOVPxD5we+qA=
X-Proofpoint-ORIG-GUID: zaxRy47GWwhCrztdVGrWb_ZNyYE-CzVQ
X-Proofpoint-GUID: zaxRy47GWwhCrztdVGrWb_ZNyYE-CzVQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/15/26 5:27 AM, Abdur Rofik wrote:
> Add device tree for the LG V60 ThinQ 5G (timelm), an SM8250-based
> smartphone released in 2020.

[...]


> +		framebuffer@9c000000 {
> +			compatible = "simple-framebuffer";
> +			reg = <0x0 0x9c000000 0x0 (1080 * 2460 * 4)>;

Use memory-region instead of 'reg' (you'll need to drop the unit
address too)

[...]


> +	gpio-keys {
> +		compatible = "gpio-keys";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&volume_down_state>, <&assist_state>;

property-n
property-names

in this order, please, file-wide

[...]


> +&cdsp {
> +	firmware-name = "qcom/sm8250/LG/timelm/cdsp.mbn";
> +	status = "okay";
> +};

Please keep a \n before 'status' uniformly across the whole file

[...]



> +&pon_resin {
> +	status = "okay";
> +	linux,code = <KEY_VOLUMEUP>;
> +};

And please keep 'status' as the last property

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <40 4>, <52 4>;

Do we know what they are connected to? Usually that' FP
scanner and/or NFC eSE over SPI.


> +
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";

Please sort the pin state nodes by pin index

https://docs.kernel.org/devicetree/bindings/dts-coding-style.html

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default, you can drop it

> +	usb-role-switch;

This should be the in sm8250.dtsi

Konrad
