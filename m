Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994561;
	b=ipQyq6RESLVXl80GkqtsZ1ALtW/rUXQsbAUiKjF5x7tf2YoohUcV24r3GXrMb6NQ2SnT
	 r1c1y27gQog+0diUYRCAYN//KoDc8b+qD9UnSZSK+mrZOPSGPoRyiG7yiPcJRDeNzcEvQ
	 FB7WTRBX8MPqwDUnt3EVpeuNbs76AZL8ARyA/lyx339WLV0IRH9B0xN1jvIgvIMU57Hm6
	 AzMrbCL37qcq2VOxjMy1EDvdkrDdCrsU6BsQ830M/zBgr9D9mpWHcv+F5SDXvjjgBVS4A
	 6HtPMGkx+t/BG+AGiCgch+mvBMWlkqiG3GVUSX/CKmGiXhfb75RRSfZaxfK5FOiT4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
	b=JVc1PmTjfTut5XGpBY1QKlmp8vmlXpVBYN8wkwYV+uI6su92zX+0E551NRTaVlwOhoKe
	 P76rNYqVgKpI9EXxPRS5WCyC/tZDQckY5lD83xmLl5KTSSUQdAdMa0tdvMSF9i7l+fVRr
	 KCj2ORw6yWMT/TqXNRBAFrYX6VU6bo3hOm1uyJBdZ3KCt9rJTnAX/gVkFnMxyznauoQ8/
	 4VlRs7RNvjwwtFttupjGLJCfAh0JWZRQC3Oc64aOIFF5s/4oHDEVRM2hdg45qjISrZUHl
	 ILz3+cvEqV2+H+1yrZGEvzOAhFZP7Z4Iwkhsc0J71+8Te/cqDV8splPCxstCEyN398Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Iv7yZrJ/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1SuH50A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ED0606A330
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 13:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28ED0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iv7yZrJ/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1SuH50A
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDb23115235
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 13:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QgumG3i18VDD4u+zebLmGwXE
	GsvHJYiuVZtq9A0V2aY=; b=Iv7yZrJ/zAt6PE426IRJ1BLa83MI9qSJbx7OBaom
	w6gzu3+X/hgiVw/N7FWG+uWwpSLDxhycjcMV8PWn/3zl88jox5xoeNQjSo1OuZOm
	A6EwPkf0mGWqaQZ5XuwrOYMF/iRypBc4/T6oN70R5MBcIGXN0KoKi4SqmQZTggwm
	5bD2iOi1KB6ZSKdFYqGeIigqdPD10YBcFPPVJv3tLkc8XANXSAEfPrO1FVfMzxg5
	I2CNB6uFVQseQXpiqxQANCLKmC+6Mt1mDUFA9EtdPPZ085hTgJdqLO2bdpNS4Fre
	6X0Y2PPnaS4ocmbOTDYBUmcG0rVE3SunV5FqwDPXrfeeRg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk3ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 13:09:18 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso265599137.2
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 05:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994558; x=1797599358; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
        b=V1SuH50A2FXvXLO9gKdjOuN8OPxkpGwd3OCpeAdMl9ZuQHWiRu96xvNSs/YZwnc9o4
         t9fLxDDgyy0UhOKIzcpZLBjewio1o+/M54tnXL/Jehr4+6/Z09fCO2vbvJIFbgbSkRXU
         4ccWf7+Gf/laBHOWvrMDHbO+xw/P79t68/p2dEfaQirNxHzw5fsSkLbR0NpDwF18xL8J
         HHlZ/4+2bgmwqHK3+smdZrrJfAR1cruuMw/V7kt/9KcaXDCkJdVSq6agGRk0uzZRbHZ3
         qJlzSzbrPQZndN4bAMfOpq9dGe3ZpASDUSSPl9f0ShbxXXZWvzMPJsibxhT+P8r0HfEq
         wf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994558; x=1797599358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
        b=T06hm3rbgcCIZUucJaUEuUGuW2pzrX6f37H2viBUvF7hsvDGIjM0nLMmtWTY5Kd9wJ
         3oi/KFcjXIpUcNs3twrWYjTVGrOByb2nHX+F3aCKfTmFa2+Ytk7l5LkS5rLz8SGJcJ3C
         mIUKamUV054tUc7rRIHKxXoowS0M0Wc4lP7BbUSpqiw/Gt8GToXT3/n0nbcnT5K+LOWT
         K5Wi9N0pHEfyM01RIs+RKw8U4zH3uwnLlogo33zk12z0mUqj1NniCR51WpOTVhWFIU3B
         NyaTtfEVXQfKZnhDB3gyKFEVDJMXHN1F9rIt1DbeJ93Y9N4jQhHTjB3+aFxOpE6yv1pg
         PxLQ==
X-Forwarded-Encrypted: i=1; AL+hErHpxQ4QzOr12kzNCbedqi1KAL7WvmTWmRxYLgiGQY6WFrK5pbJd+/PT1ZvcES8LwOxJb2MhwmVDvpdPTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJEMRpUgQ0DuqqP3fx0gU7720Yt8Khe+45F3ye9Ik3k7u1uG1Q
	uhhlt7embRxbaPuO1wQryG34hVNH/n9eUjoPr69n1TYivvaWVNB5JPNn5+n6JohXyNvLuUJ7Cng
	g9G1/xfhgI+gm1FZGpghlM9coQ9T40SEjQZPcO4JygdLDacj+z26aSVgb6FxZPwmpgw==
X-Gm-Gg: AZFdTZdt0wUTcHlziH2OIKIKbrrYW/qFEBDe7zo9Ch9ARvyezb3aNmYJxExpFeYUc0Q
	MfWGUEGJl8QwleS0YFJSy1gblrdYKBXftGgspMPbf+OKzs5i6haYpHzkL1GxoyU5N4oL+Av+b0L
	NHvDAPF3nVUl4Oe3lqH4xqa5pzj172lZLa2jPPGhjq3rm6RKvLRN6vWVDGP3XiavnRr1+RTQCQL
	BRlvzqMIg9DzDtFMM3UXnVq0g/fpfoCvMSO5WM6PPAoyK6ESaRKatOHZCAz6vWzgGEYHM79rP8Y
	qDXgJgG86AUSWb+8IBkK39PVqnhvVJxuTexRBHSOpOp1iWrnGNo5zq1W+AyHYo/1sCPkimvaYn9
	WiBOpblgHis/c4fAtZ1/AYBZHBsoUobdpFGcLACxBGDWw2TqoD0ji5h7T6YAWswBaH0LlQrEnBA
	==
X-Received: by 2002:a05:6102:a46:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7db731efd86mr1894169137.11.1796994557199;
        Fri, 11 Dec 2026 05:09:17 -0800 (PST)
X-Received: by 2002:a05:6102:a46:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7db731efd86mr1894127137.11.1796994556549;
        Fri, 11 Dec 2026 05:09:16 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm48365165e9.3.2026.12.11.05.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:09:15 -0800 (PST)
Date: Fri, 11 Dec 2026 15:09:14 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Jason A. Donenfeld" <Jason@zx2c4.com>,
        Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
        Vincent Huang <vincent.huang@tw.synaptics.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Shujath Mohd <shujath@outlook.in>
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845-tama: Declare
 touchscreen as a panel follower
Message-ID: <tuhvlres4ybzkhk2xdlnu7gqdjmzz757xokvrcyj7tdbcxzsqy@tvcdpbn7qhnz>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
 <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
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
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX5ULu7HkSAEr3
 RyM5aSjazVDQFiMMadpoyEirBJHGUeF4VK7f1dWVyTYFwFsu6PKb/nguPnA814vkyBhu5QZm7ic
 cpFW9GoEM9fekJFW4HdztevClY7bwLRkOJTLXFGeHUdGr4DG4fLOMCQOGm06z3s1D5+SCKNSO4c
 i9TsLRPrjURVDlszqNLpwazzUMbfecnb1gxKyalPQnf9MhZc2tkQJrvPs25oPllcrdnsyFZgdk3
 pZ5EbxqBQICF/BDMM7EP3zyCLBpe5RDSLK3Di+Ujjh+y06etfhFjgRfilYzNTjk0DNnoEgmhGEH
 lDUBsxxH7FaxVeI8ocMrnYpMXAlTQjIyMubEhzbzB7D2tUbfYRvM6N3u6/M4mZn2QfYiYW2H/jp
 uJAPN3kRstd2JQcpzAOz/ubhd54loIDqnPY94zXrU3P+vnFjq0ekeEOPZ0vNwaySCDNZKbuMJC6
 Kk8P4nuOFI2zceHLGCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX10fzXdD7/msB
 FNpWYe3eM1QHWeLwi0yJVIq2hpA3YbeUtPeQk/tnW5UuNo5OQhCCVWJpyZGEQHabF/bbC5DUFI8
 gFcA8DgcoS1ZRlG/BczKVid1BZkQC2M=
X-Proofpoint-ORIG-GUID: 7lFGVjqr1a0xn7OXBZ34Ax7dy64pkUb2
X-Proofpoint-GUID: 7lFGVjqr1a0xn7OXBZ34Ax7dy64pkUb2
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf5fe cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HB5U5TJZTutK8p45CLwA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-09 18:01:48, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Currently, the touchscreen relies on the idiosyncracies of Linux and
> fw_devlink, wired up via a totally fake supply reference to keep the
> driver probe order in check.
> 
> Resolve that properly by declaring the touchscreen as a panel follower
> of the in-cell display panel.
> 
> Fixes: 3ab8216de2fa ("arm64: dts: qcom: sdm845-tama: Add Synaptics Touchscreen")
> Tested-by: Shujath Mohd <shujath@outlook.in>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
