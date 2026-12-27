Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348082;
	b=WgLAu+2skeUieaFkImKMA1qjAxvIc958xdltP4Cxf4nG/4oipYYLFdfkrp6nos31x8qS
	 p9ysrS2+3JgY7HEgox41hDmi+GAeIau3dQbktPHm/rHKu6dYUWDVinwAJ2vOaBVjvEg0v
	 H4UWwTdSrXSu+681uuXHJBlmsilhCugrfTyUAkQs5qWIOd5erMVIcZL1OTHt1eGwLqrih
	 bpheacO/gUqVNI/xlyR/5wqku2QOP5H7uNGMDA9QSmP0eEcPSacN52V9Ul14cpOaknPgL
	 0toCqR1ZTqX1dw6KrL7lN4EvHujF1QpHI+GBbusg6v5TOct6H4VZxysb6LELDMz4x5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
	b=FWHv7iRPGb3+mQ78Gyp8m2uwCMC6fAxSsWaoBVnSG8fymL8/Q3RpHdMU+BKk06EDdn1o
	 aIdt1zP1zvuTSL/dFjWdwGbLH2W7KwuEjPR0GomByuaUAJaQqAs+JHc9/mpctgxJne41B
	 dcjg8sZUa9S6vYUdIJYrelDoxW1arZorkMEO0VPnU8cNIIWIW9hgtaVyLOAcEHniVlQrn
	 I4uN7qefe3vAm8ZCXtr5fUs8Z0KJ/hnmaEthYAVIW3VFzP93eJfhAJySgGC+vl4LUrG7F
	 ADdy1AHHWiwLCh0mOMNcRS2iQ6qg6mS/9CuT2VvjzLn1b1/N5x9+Pr/sNxvkJWRL++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WYmy/5To";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHmLLp2W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43013606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43013606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYmy/5To;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHmLLp2W
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RU2s887683
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=W+QFjRn3Pcv04flYtqsM9RJ5
	HpYc2zvHXrfILsdKdKI=; b=WYmy/5ToESE7yIlLpLDnyg6n7fkl6Kzr80tYqgBc
	HMZyl5MYFXoWbNzdc8mRis06yO9ZixipAMdXmPeH/f4y2oga2F/5llFsq2vD6oQf
	qx6hZYPjeUGZY9BHbMm5uA87cXtS9Kio4e8Qt3qlwP51jDulsZ36/K9ogeY++YyL
	/nLwwkmOCYdRJAWaHw5xwiPG2zycfIkVlWkPxnK2S4fV9NyC8tajwX457lsCu4Xu
	IgJOqh49c1Wcso8daS6gawOXPwdgVAlXns5AF+7yDq8lQ3PMax3KNnZViZolNIKD
	HznlKf9/w5umn2vxG7vyU1cyRhYgi844ACcNAGgv6h4iGg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yhy5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:07:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so877178785a.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348079; x=1798952879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
        b=GHmLLp2Wqi3gufQexCYnIeJKln5g6Gq6syr8HyTNOGY0USGw2Z3jJZCVhDk3lSduQe
         O0Q5+SrreagKnfqeiBgve7IdGA/jwa+7LJ5owqvpsLm0kxZq1uaZFM3+iXHdyMZ+1S16
         5aYHnljPwkXG17Cc/RGft5GKAJWzFIg+QlIC3Es6fXzM4JP79/Y2RzRNZIPlyhQIF8w5
         VLYKZKZKbtmtJEuR4weeJo5dSDjdcEQJoKz+btxKrKBZwmco2nLWz4eddU3x8hp8CqSb
         ZEfjcaA/0aJWATkbzOYdepJVKnur2+5A/uln6uraXSgODTURoXLv4wW1I4+Srax7pCx6
         RfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348079; x=1798952879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
        b=D1Mo3yCMz7V3ZhVgpb6fRxIgbR+b/1M4yTiLhOgr0MDfYQS0cBOqg1wx20vR5r6k0b
         3B+laSzgTVVMptCaMCLYBhXDzQQfEHlhPIOdHllEhoNpQ20DPBrwuNOSdX/WTr6GtyDh
         eN/RPszf0+xlesCtPakaJb7U28GSK6jxNsf2rcdB4GpapJl/zZqmydjW7QaEg77l3Ni/
         bYIfp8U6rSvJtmH5AwrWJbkiWJgwkla7LFdx8JMt5C8N3QTyZDKFFDdIxNwLSuVZhp5W
         lqqAvooogXRurhxXO3ZyF4FWgWZxjksHfp+sCz9RuQkEGYaLOxTE6I3d/oLaAvfPWs3S
         WK9Q==
X-Forwarded-Encrypted: i=1; AL+hErH40J+xS3dUjBCOmKA0N/1kCiHqVlcW07/vhp7uZf1HrwIwqtreZJnH23uVYSA7IMioVyHfBwTFe4rU2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmn3p411aS3p7ylhRcZX2SKpVhbLzG+sCil4iToUC79HIM2KSS
	C1VWWIRtWtCtJ6lLL+aWTEyvgHjG9Q/lnpra5286fFjzkA6boBHo5lBTGvmNKk9v2JMKta6kTPk
	iBEdIqa1zeBo4BVw/wu55xDBtJZg/q69MffuX4pqFkeTQV0ylGtqVFgjXGc+LT4XAOQ==
X-Gm-Gg: AZFdTZcrZBtB0FjVrfOxpANHPiVq2rdd+hrKfPZ30m7Y8fWiKDzk9963utSq/9WErOc
	rJjH/qH1PzM1tP9MWeeaLSAjsi6jvalrAEPCiRcgPUvdWHj18Wwyddz82n0LZND6s7DXp5NxsRG
	RqGaHnfqPAPi26Dvnvw2nagLXpmLeFwHEG4WUW0VDxADhV+RqpupWnF5IoLLgz2qPbZpUM6Audw
	2a3JqgbEajmh6Nzj6y41Ox5gXXQA3u24sirdYoTvg9KAKEHOUxYyFXPQ2p3UDgNLP2iWIr63Mhb
	2V6SVP3JL0VtmaDTHQt+H3hKlYxRXriiODlTQzMHRdHGH83ix6tIbfsQraanRxGJB/ezpV8M9iM
	2YU5c1oErKa8edGXWcm7la4P3q7AOKB2rqQly7Q0ojAqQ4ZbcIf6jbAZJcGmv205u4EQq7H0eKA
	Skw4gFo8+3s+djIP8DNNeKUari/WqMLs30EXcSC/hcJKg6DgSTbajAmtHI1gWBD45Q0bRJhUL4
X-Received: by 2002:a05:620a:4144:b0:949:402b:f1b3 with SMTP id af79cd13be357-9562c6cfab1mr2975426585a.70.1798348079101;
        Sat, 26 Dec 2026 21:07:59 -0800 (PST)
X-Received: by 2002:a05:620a:4144:b0:949:402b:f1b3 with SMTP id af79cd13be357-9562c6cfab1mr2975425685a.70.1798348078656;
        Sat, 26 Dec 2026 21:07:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f964bc48sm155941e87.12.2026.12.26.21.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:07:56 -0800 (PST)
Date: Sun, 27 Dec 2026 07:07:53 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-input@vger.kernel.org, dri-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to
 usb_1_dwc3
Message-ID: <3pts2emdm6egxzmr45wcsydpllg7tcsp5n2zwg3mwtptqb5zcd@xn442s6mbet5>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-7-rofikcoga@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX5Hssn4aEeGiQ
 AlBRlZb9UN5GrLNctyNY45B6nq/cevQIndVZ9jjnhy0+/3yK7T2GK62HuSdGQ6KZGSyK1A2PHde
 dVSp76v+pnXmLWNyflozgeFyTY1aUEs=
X-Proofpoint-ORIG-GUID: OtG39QE7hDQHlZxpzF-kLZPHFxuFSm8N
X-Proofpoint-GUID: OtG39QE7hDQHlZxpzF-kLZPHFxuFSm8N
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b309d2f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=CKX_rk4MS5otWgP3oqkA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX1G5QdKHJGvpq
 j6Z+a1r6xLVfeO15+Gp9ujs3POSyKOUVtDjeLAMSy/LUE3BBqmOz1eWa97R08NW2VtkoAmu61Qy
 6A4wSOyGPDWP6lvWOVzFrJeh8FpSuO5FhnV52gKH1G/9qRzQcha91lw28RXDnnmjWA0zjZ0kAOi
 4U68ce7EmGdH3PCYW8iN/Ug61x/6zMy5Obfeeih74FX1WaFJR+DJVJZub8WcRxQT6lZQNQpzjK4
 kvnlu0c0BBVvkvUQ4qgFLm7U6mbtyVxGYWULqSPW7lvnUppaNK87qi+S5vKSRWM12GaBGpxP75P
 VG9c5IaZOBAF7KtThP+4BePc6lB4SukO2IBr73M4TeeOTz22ivycWeyf2YFbGXFA3nUe9J8i569
 CuiFu1aUYWJQduGo/b9p/39F62vMnPqoqSwWETbi2vyF2+bL3h4rAx9tYQ+v259hIk3zT7GlzM/
 Lam9Tax5HuERnZsoQyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1011 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Sun, Dec 27, 2026 at 05:46:22AM +0100, Abdur Rofik wrote:
> Move usb-role-switch to the SM8250 SoC devicetree, matching newer
> Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
> boards using the default OTG dr_mode with a Type-C connector do not
> need to duplicate it.
> 
> All existing SM8250 boards either override dr_mode to a fixed role
> ("host" or "peripheral") or already specify usb-role-switch, and
> dwc3 only uses usb-role-switch when dr_mode is "otg".
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
>  1 file changed, 1 insertion(+)

You wrote "Move...", but you are not moving. You are adding it here.
Please drop it from corresponding board files.

-- 
With best wishes
Dmitry
