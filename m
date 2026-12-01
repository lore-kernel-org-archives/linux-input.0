Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131909;
	b=3DDPIjRKor0sx38OU4nzA8n5tgTWOTSSdW1Gje+6JjRd6oxXm/SQaxB1F8/z6sCvvMnr
	 GPGZuYmTzbiJN6BkcAc2Ox9iD1jyx0qpofhYchbQ8IDM4sNlN6/57fL8PZEaJDyxHJC+I
	 PGzewJ2HYYaZHoUMlK+TXcA2HSHOHA79WfJoN5o/oERJul5QZ5ajZG2FjNBgTzsa+eqYW
	 v0g3tVsoyESbJWq3KObP+FUemXIpV+qJRch3VtvgGhhBjEN2wpthZDHNChUoN18FWIgGW
	 rsnYsdyLvE3z+DnM9SC2/wnKV66J2McsBnm/RRkk7aP7VviwG9Is/KRJpVfzsZVeC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=;
	b=Xa4MKfRZqcG99QhApICn7T2JTmtkGF9clCngOEBxj0M0h1jW3Nj1URURer21MDYcMaqq
	 2vW7Q/zZffM56sCLh0ElsPib26UCQrY9QJKMRkeyyNdTh4bWW5qECRF7Ib8nrzuV7W6un
	 5D7oUM/2I/I/CcuOneTaOmUSffKD4DFWmIboMrTupLgJdu/JIbjk08n/En643QmZiNO1I
	 FD+pEoz8XaSvAu6WMF7LnPvZGj6fdKeI3zvazluAEQ1L9rbQ4YY+D0tkXpzm/qHSO45cx
	 MosrBfQRPubBLOF+PMRAw+UCxO3b6MNs9tfQr/ng8+dXHt27QJO2ni5owUCjBQuEzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlmdNb+i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tv2XvxQy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FD0606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 13:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlmdNb+i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tv2XvxQy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D3cef3377625
	for <linux-input@vger.kernel.org>; Tue, 1 Dec 2026 13:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=; b=AlmdNb+iHUlcMpEM
	qFaS5Q7R4nvcl4qcAwLqva1ZIo9Tdbri568BMEmu3D3v0TDvGALXuSYoZbvKLp9B
	eJVaymVR3uEXHf4PFz4zsX9/JPjmCru9Xlt5US7uuaZJm9lShTamX14EXz8bb7nh
	VX72A9O2yCqEZxdoTahGyF+Krrh3uxXer3/bpmhBSwYlF5zBE23wrI1Dn8CQTqhv
	XuJVefKBEJ6IDeuOOfChL9VFBH2qGCr1Yb1ICpWVs946eUy48HbiBHLolS6eqL50
	ehFZmTxuCIFun+wPtgnKErcUTVKiCOP9+TJhzMC2d0kBPYRL+sqjIXHCXTZLSHo+
	FLlaqg==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hbmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 13:31:47 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-716f3d38655so422792eaf.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 05:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131907; x=1796736707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=;
        b=Tv2XvxQy8lfAZVOBPkAK/Qy1sHoqED7un5cxuXvVvddMQ0NVAkEg56x0Z9/dQmzKJO
         ecM2Zxy5kROs/oiiWcaWtZWIH0WTARZM6Y2Y/l/8hNONKGC1tyd/TC12uFyOCLe0snZZ
         MofrOTLBU7RV7dmmE4FWDQGJq07Iqe05AgH2AQOzGMDwrMY6WzezPxQn1uDPLIS9YxRg
         Nk93ySBmGwF3GLDniOG+kVhttibcCEHIC7lznUxupbzakbciTYbA4SdHCkMYBwRZFPEt
         bS54uncFHhys2s1cSu4/Fqkq1lVBCi8TcN3HkBP1bsC6IoqQnx9DRv1O7zGVrZnIxpmx
         qw/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131907; x=1796736707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ11pneVoogZ0yBj8WijPPVH2iWmgZiT08e1X6tVNNU=;
        b=xrPhyq+Usq+o+CeQW4u2qn8nM4GPJ0IXqvvtmb3XOmte64iAhTtetSKog6mDbzh7gG
         VHiLZ7aaY2ar6XEzM69wvDWWaerDetlA6dda4u6LpmedgIKNr7HxqyqCitDBaVbhxDdl
         6+3djUBdkEmEISd3O0X08t5Gc+4w+01okbL96EyA1NbPSPTzOS1KBnLJRXXEz+oUJccI
         Bc7QH3WweuMgsEf5Rh11SZq9TUjHKXyGCzSxdj2c5erBFsz8cOPL15R7y+PtkeIGU0Vl
         oEXnPbO3A0l/PVtC/lIm60FGcv8fHWTYUq1s0gUv/5XcCDmvK/jgnftqhDPcahBNX+g9
         HAzw==
X-Forwarded-Encrypted: i=1; AL+hErEGRtvn7GBAg9+eJshJibPTna3z3AG/EQam5kq8DK6HMOQOGEg/RXPTlsp2Ut4ONPOSPnpKZFWF39o22A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SmAAc1Msg5TuSLfqlL7IT1ITJUsSwoK9Tv/tdAf+ekTQ569Ed
	zBMzFK1e2TYb4VfArn5oCri9yg/xYdynQWadLLFjmlnnH18ZjaMeUznLfCNkjWq6HbvuunFYkMN
	oqe69EKe8d33UEYjTqSWI3O3BMhzMSbgKyZhQMN1PL936w3uAxKLvptIOtFC4p11rfQ==
X-Gm-Gg: AZFdTZcfdzssk5L3VV437u3kcPJq4lgaAV/kXLyf+eFVR5RNI3b4nQYlDoNwhCpspG7
	qv8+SO3zHteP/Fvqn5G8bHA0JIcBqCpmO4dbssY5dq5XxYIdnGnZQksn+0G0thJZL+HAdF5o29w
	VDn3Z/he5LH91pZKz/infn5hSPq6ejHafQFi4zbwUvRlGUmUdEn6q67LyM25RnnBR6vRianRkQ+
	BJRNvuvt07TLYm8cZb5ZdWyJ9g5xwL25plmofEWgJIO/gRGRC/FfnAgD1Qab3bCJTsOC/G78SIO
	RP4O9fhJqWimk6RP3Xar+mkTyQ+HzwEgQnmdit18uKSYyQhfDkog6gKghba9Wq/SiX5pUu4Z9r6
	nkoIynjL7VXje4zPqOPi751UhGuMuCd+P9RVt7HxRgp/GA4QFbQBB/sIKZRwJUB8VAGpWOQ==
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr35643298eaf.1.1796131906842;
        Tue, 01 Dec 2026 05:31:46 -0800 (PST)
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr35643251eaf.1.1796131906347;
        Tue, 01 Dec 2026 05:31:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm1286470766b.69.2026.12.01.05.31.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:31:45 -0800 (PST)
Message-ID: <711257e4-bd6e-45e0-a4f9-689fdb6e29f7@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:31:43 +0100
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
Subject: Re: Novatek NT36536 touch (SPI, no-flash): how should the firmware be
 handled?
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-input@vger.kernel.org
Cc: hansg@kernel.org, dmitry.torokhov@gmail.com, phone-devel@vger.kernel.org,
        kholk11@gmail.com, gchan9527@gmail.com
References: <179611371702.1830771.5623175931444724109@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179611371702.1830771.5623175931444724109@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: EBzdXjd4ribgv2Yoo6RtPqgN5fn674-G
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ecc43 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bjMA9wLGgdFPu5l22LMA:9 a=QEXdDO2ut3YA:10 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX4yg+oNWW7ahQ
 lEmqYG2XasjHzoUog9Djc4E9N8I4gx67tGCcdBo4CmlTI/v2+39OKjlCyXRVvdbK6BGTy5/+MaR
 dhJ1gnvvbBmJgN4mYyO8dMHs4vm8uFU=
X-Proofpoint-GUID: EBzdXjd4ribgv2Yoo6RtPqgN5fn674-G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX7Aijr5tZsxMk
 jznGDjf/YEXDj24Jt1IZKoZn/S7sa6E88qYYBh3XycrUgJQrc93e/Ba4TxyxbMxZlckNcWumHrK
 Q2eE0yJ2ajBJNVWINV5GIYjMlX6gn++Q1vJ/kzr3XSecaPRtO03Z8UxGQSLYumaQtNM/48yiWTm
 GJUEG1CijTdr7L4gjIXd3afnbcE7oC2pEe+9gvXvnqZAT2uv6caCzWxobI8o3DPh7HTs1LziyaV
 nM0u0ZMLZ4UaOobzQcqdLf8UIumXVlYN3YfTnVAqg1PlPP2yI3i5dW5aEGK9gpDBZr+bnjks6g7
 ONxflPMWj9fKLdZZs1nB+PVOPuMWwt1xCtokq0tKLCKlgPT17x1XvJY8CZKGDs7T9fqiLZ7wVoh
 1v6QaZZWL0LV1dsWUyeQBdtgKeTQ2x5oiRWvQ/09l3d0MKZ+/z8RAOGDgiejZ8URl56HnI7Hzsg
 mMNUbld92/yhcwSzVgQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 9:28 AM, Qianhui Xu wrote:
> Hi,
> 
> Context: Lenovo Legion Y700 Gen4 (SM8750) tablet. The display side is already
> upstream (panel-novatek-nt36536.c, compatible csot,pp8807hb1-1); the touch
> controller is a Novatek NT36536 on SPI and it is the last missing piece for
> the tablet under mainline.
> 
> Unlike the parts currently handled by novatek-nvt-ts.c (NT11205, NT36672A),
> this one is a no-flash part: after every power-on/reset the host must
> download the firmware over SPI (the vendor driver loads 4 partitions into
> SRAM and then polls a boot-ready bit). Without that it reports no touch.
> 
> I have a working local driver (926 lines) on 7.3 mainline, and I am reworking
> it the way this family has been accepted so far - by extending
> novatek-nvt-ts.c instead of adding another standalone nt36xxx driver. Four
> patches are ready locally, not posted yet: transport ops, core/i2c split,
> SPI glue (address byte plus one dummy byte, single message) and a binding
> update allowing SPI. What is left is the NT36536 packet format (16-bit
> big-endian coordinates, one byte packet checksum) and the firmware download.
> 
> The question is the firmware, because I would rather ask than write several
> hundred lines that cannot be accepted:
> 
>   (a) firmware-name in DT and the blob in linux-firmware. I checked WHENCE
>       today: linux-firmware currently carries no touchscreen controller
>       firmware at all, so this needs a vendor redistribution grant (the blob
>       ships in Lenovo's factory image).

This is of course the best outcome, but you're unlikely to get that
permission. You're more than welcome to try though.

>   (b) firmware-name in DT only, with the blob supplied by users/distros, as
>       goodix_fwupload.c and apple_z2.c do. Driver fully upstream, the user
>       has to extract one file from the stock image.

This is the realistic outcome

Konrad
