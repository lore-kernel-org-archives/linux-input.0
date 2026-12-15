Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322238;
	b=FKV6PXBOqczBnTq0Gr0XK1URDTKA+zGEt4xPZNQvRvtTkflOU4TkmPKBDHvHaYcL/ySV
	 hhNHYPjITdP5z1pDcqEKa0Of0Ozc4f51J8MI+lNQfoqkIHGY8tWgLuzOG60H2QGRw7Kuj
	 wtNqOB1ecD/fpqs5WW5cC67RkJKvippkuJ+3JTAHIEdoXAxRssvXGnB4mjwXlkDcSLWz0
	 5N/HST/xnWekvnFGGGC/3llfhqYaPfHzK2fgqxZkP+IOcS522yyERcvwyuzS/hsAugQj6
	 0fWsIaXbKcaRQ7VxfD9z7mnqQIiojgBJJVGHgwcRfkMsCHV+FleM5YzPpvoC8aDsqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Pm6oTXVsIlKSbsKru+T4e/Q5mzRSbtWzjgg8qx38dQ=;
	b=J/GtfRivjm3td2HVOPFqokLXPqb1xWPvvDMRbKDybdfViu1vVboY4bt11gKy/tMmrACU
	 WCT6su9TmMywE0LLVOds4U8jy58xW9/bdZeNoEcd21PEvcbJYLJBmhJRBOXVS2FyEC+Th
	 /96J1THYv1n10RJKt6ixqRT1vxm3So0ncgJ2zx+/T/ONIdZjlGxar71n9riK8otKxkLgp
	 wP7wo8VCK8gBCawfY35sHm6rkQkP3O+72J6mKzYsytztVj8Uxq4AtEPLkTdBX31IT8BNg
	 IrrQFJQpkgl5E9/CfmdfLudpFXcANFmrndn0fGG12Iv0hPBBfUo85mST/4ge691b90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XT5paV6y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QB7L8B1L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4A3606A321
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 08:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XT5paV6y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QB7L8B1L
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53OSK144938
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 08:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Pm6oTXVsIlKSbsKru+T4e/Q5mzRSbtWzjgg8qx38dQ=; b=XT5paV6yAQTjsbTC
	Ea230yQpAJI4IIcOPc5BRXpmACZWuvjnkjAGjTqtKc5UMg+c64ttKA4dQUDoVVKJ
	5FkZBERzk0o/oZ2uUeqI461fLDD4NLovy+Q6wxnjimUIzyj8hru+x2LF0AQ7mPPb
	SYjo6AP2Y70toas4P9PkOQ3K4SuBnFKeSTo2NvlagmJnbeNP9cS1i2wQRGx/pefh
	0JUeQ7ax3/etOrKLltEcxTjlyUHvuemlR8RsP3BgB/BYJOOBn6nyjaFtSZRM0eCG
	bLBf0+lJQH0y7995bLtErd3Yh8ltFRnEcuelYEsRbPUovjgZ+P7/iXf21kXS4xyj
	X1IeNA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgnhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 08:10:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso1293001cf.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322236; x=1797927036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Pm6oTXVsIlKSbsKru+T4e/Q5mzRSbtWzjgg8qx38dQ=;
        b=QB7L8B1L9z+WrZJoZwU7E9M2YsbVbveCV2ose8fsIa/RZ9zgusBgPP+184UmoST+ea
         53mdsGIs36l8R10ktREyBrlgr0+F1Djb3cs4oEzeE6ZwnX18LP9wFg+d8bjpzy7q/khD
         iE9WpTCnq+antvmErX8wuEUz1oJfdHKvNq1491LZP+wmyirK+MZvi+7nrMgq1JssfYub
         cFYeItQUZzkW1HXkaxp/7jWlWvaXuDm09V1L4hVbK0FMuRRHV6NoCcroZTnPhoBVm5ly
         vH6NHLyWByRrvA8TAbkdzZZ435V0j8RbslxzMliH2a1Y9bCdSowj3DDoBhVG+F845c73
         mgTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322236; x=1797927036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pm6oTXVsIlKSbsKru+T4e/Q5mzRSbtWzjgg8qx38dQ=;
        b=mgTvyVO1Pl3Z2FIPMV38esNZfr98xp/lJmXfsdHpwBxy9bkbcuuqK8cf+D6INQbo0a
         nhXx4crabBh8NSlBb+63LopB1SC0Ek+2OuC9398eW0I2ZTUmEu3blkA6u5iZ7cOLLZcV
         MAPz6GAX+U/tW+B41NH4EWBU62pbrMY1/pi5U5eXB9oclopISgZ1ovBhfhWk3qMOZvGP
         Whz2F6h9n7ql7QR8X/U1LfdF51BBxo0m0UOPP6lR1dti4A/ag5G5587GCQA69Y3TfBXI
         ODAJdesy23llC7AWCN9TtFzpFb+cobbaV98rRWH+ccfwP3Ehlq2ahNqUwdof8jkQjgpy
         Yx+w==
X-Gm-Message-State: APuU4Z8yYxevI8cyHWBRJrdmqw2Vak3P1yWjsWUKglLRrhaUjuNvgQsp
	5IpuuJv0W13HiXJ1RqQmYBbPhWnqi6NXq7ZDnWa0v7aaS1BUlhxOJpsRQ9X1Hh5AYNZowGoePZ7
	EfSYJX3gqTvMSO4AGNQLd0Dy5f6MGE3oW/MJxTXqYP7nUZ7ryBndUGdOUmlxSIZRchn+tqURtiQ
	==
X-Gm-Gg: AZFdTZePGCY8tajiE3t3GaALBnIy7tRgRrowi1TsTkn2WretoRY1wY/RTqRrnMG6KP2
	Hso73AfZTtS8fl7Ha1gItJF7hH7hAocGrY8SfbGWaMphLKK8CcXwi5lxA6/hQAO64KgcLkRpt9j
	G+uAKFCzGU7rZzq4BxulYYPWtm2GiiV4QyCFBr8kybMLs2Gfffgk7WxPlbldDd56As+GcDIP8RI
	GPEr2ccYqjbcZQB6OL8ju20D+1dDYvi7EdoLZrXx36fnHDoq0vCl+WUG/p8bBNyuQVO+ksG9OSW
	wxsbZ1Eqq+cYVzX/+5N96K5Pp7/zN2TMrKXj3CkRND9uhHxCgxtTGKxF7vA9gi8WrQQz3aJx1ix
	Tb4+0YLIbzDZD9fnGdQBQTWxZuJEV+y3Zx3eQ95JMKxvX1EilCPuAmixQzLI86lT7rWzrVuo=
X-Received: by 2002:a05:622a:a211:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-56030fae71emr23729871cf.4.1797322235703;
        Tue, 15 Dec 2026 00:10:35 -0800 (PST)
X-Received: by 2002:a05:622a:a211:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-56030fae71emr23729601cf.4.1797322235267;
        Tue, 15 Dec 2026 00:10:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8069b1a72sm404509a12.37.2026.12.15.00.10.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:10:34 -0800 (PST)
Message-ID: <5d46c2f7-fda5-4214-9081-a14c4e27ea22@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:10:32 +0100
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
Subject: Re: [PATCH v2 2/2] HID: asus: Add the keyboard backlight of the
 Zenbook A14
To: serdeliuk@yahoo.com, Jiri Kosina <jikos@kernel.org>,
        Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, loic.minier@oss.qualcomm.com
References: <20261214-b4-hid-asus-a14-v2-0-515a167c5295@yahoo.com>
 <20261214-b4-hid-asus-a14-v2-2-515a167c5295@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-hid-asus-a14-v2-2-515a167c5295@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jEbclPiHVYAnjQqX-GSIyFR_-kjRf5We
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfXzdWwLKg/LOYT
 KuznmfV1iEK3uhFpva63YrDz+c8e9+50c3HK6hmmdS1QPduMWeqMlXmeW8TFvCXFM427X8lHos2
 p2enfNIIcM4QuYmHd2oVCW/et3FMU1/Ln/dqJ7GnmqoYZuLBVSAkEjTthnHKhSdXq+nzyBQNPU1
 VmruCATPSvGx9N6BSgIK4lAkhwZZRH7ikUjsXPLBVyHiu+4SbZGGkq/GLmPBJPcZ83MmdgJ0Eqa
 exnnUS+oe+uNnJD/QIpl6WPMiMGks6umRNMGjK+13b5ExRK76dUvL2L5tbnyHDwTR7lWVDNXlny
 8K+vYNjuoB2GA0vSO4whxrg5ADvdVi7qyV52Cm1HpWLRANMF4q8MLtaXfU7ffQc2Hzn5ZvnrHLQ
 IaIctUC3dSdqetySkU99BD03KsUbBzdnq8AT58bDa0fRoT29PzT6ZNOWw7NFm6pNvHpJUU6WZcQ
 faomhFIXmg5IyJNHhhw==
X-Proofpoint-ORIG-GUID: jEbclPiHVYAnjQqX-GSIyFR_-kjRf5We
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX6da+RmkUHlQ4
 7MSkRRN//2V5t+Dof+vcocpkW2TFrbwsMzgA3Kgj6yaBQ4jno0wKWlJa60EkoojX6/86NK3A5b1
 5e5uaC3eLNdZLY7rB/8IflhfoQRW3Eo=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20f5fc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=CjxXgO3LAAAA:8 a=hwr-V-otICmGmEPYHUMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150032

On 12/14/26 10:55 PM, Alexandru Marc Serdeliuc via B4 Relay wrote:
> From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
> 
> hid-asus leaves the keyboard backlight to asus-wmi, which exists only on
> x86. The Zenbook A14 is an arm64 laptop without WMI, so register an LED
> for it in hid-asus.
> 
> The laptop has a single key for the backlight, Fn+F4, and the EC only
> reports that it was pressed. Change the level in the driver and tell
> userspace about it, like asus-wmi does.

FWIW the A16 already has kb brightness control via the EC

drivers/platform/arm64/asus-glymur-ec.c

and I think +Loic reported that to work on the A14 too

Konrad
