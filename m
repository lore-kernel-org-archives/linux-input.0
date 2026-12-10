Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916256;
	b=2LbQeYeZsdUKb5VFZ+So4l4qEy6go3JpLX2fjlwytCQPWG3uJBoDXjQKn5Fx1tH4oQ5v
	 3Ec0XpSRQ6z0qgvbdKVHTYVVnikEpviC3A16I9uWmstFU2CJ32h4TZFjaNbf/qUTzJ8Ox
	 NE48r4X0zmhJnX2/vnCJgzYJcmfY/JeU6R1C3hoDY8TVl63Bq7BioX9xUK8XheMl7D2n1
	 p882nCTPkCHuy9sw2AkuEm6gm5yVEtZQ2AWQ5nB5MYHqIH7Q1VMlgQDw/kz8C14vi7hWz
	 viuhTH1yK6Ob49ITP8EZK7mEFS1u6yLk/ahP3GFxRy3PK1SrRBDpS98xU6wfeaDvqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
	b=DWf2uZfWjj1iDrufVw4Mi0TZnRFoUN6gRjTbtQ4rvsnyq65w2YdW8NsetcOIazwQxQrE
	 vUS5ykV+2hgDyP5WIu2sMxO+/z4HsV8lxkanmDgZhcZU/CdEWFQNANfCQycUGu/NX2EF7
	 MTFczCv+CjHP63SHm1j2dp+BVUvCiqHRBfuC9TfocO4vDZBiK6D29lS2/trSex2a9oOHd
	 /fg5gSjd9UGbec/rDP+xJKjdMQ2rEtRI59WkJKfDv2R94EPFqAA/FNsft4+X6gvOoMxvk
	 ysFEBZ9iEcVWqmPlgqxcn7NL5C9nsheNntf8T+gXRO7M6s3yvW+M0H6mJ6TTcz5FLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F017D606A32E
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F017D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADF8Ue3749884
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=JHzOwueRmmOj3SBJ
	FFe98GnGPi86MM9M2RS3KpoNEyZWJULVWxfE785beXSreiwPIWRxp65mpv27aHX9
	eKy5dQ569vuWVjdCdc2ACFVSWlF7M4xDU7Z4CAtt/AlQoEDwqQK7gTFnCs05537/
	dzcu9TKCiADu4zWhCaax+SNgFVGEgdPTjPdTadQSDD8V7SzoHzeHEmPC6Z4dPTMJ
	fX9utaw97llN+9IwK+nC54gS6dNC54+s4l0+Tfs0G9YrqE0Q3SIix5MRw2d5XYyY
	voLCu/QKwh7C9hCuFyhCpQyACn0OiM6x1E1r/VyYuK+5S64gyZlEM+O2S+Y/IiYD
	AR4sDw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphu3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso53400785a.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 07:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916254; x=1797521054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=RSN7qgVp4pai8dbUHKeaL2+Lz2W1KSNclsvbUYUfu1G8x+cN4UYPZIIL/9Sxo3n2vZ
         Mipv7yfNq3PW2Y6VyYyWsjBuNLs4UpxmTOAcyG6RosNfnGhmlettdmIi1/YpdqB+dCxk
         eZk4LCxMDsvnX/4Nov3OrJyO2kcWDWBJTMD9A7t/6r5Amel391/UMDRY1tZsGMlIWL96
         XjgRgZ+9B8Ghpz0r5KVC6d0n+LONnup5tEuEzsbc8pkUhjgf4PshscbW75q/GH3uTQ1L
         qng5ODIemRGhQn0z4HbDR3Gt+UzrKqZcMzAx+I/ERooCVvS9CMqLrHdu8V3R2CzaokSj
         Opag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916254; x=1797521054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=WzxFDVWNxPGihldL6r2ftXaQ69Dg/JhZuS+Hh8jehb2b8L4XmR96Jr03dfrwWjodKs
         AOtTdxDQIqF7ugBHUbPpk2oGC4Ya/LoLmw1ayK74MdmqMCSPnOl4a+AyntTH9ZrQtYIW
         7JOhLGq/H5CFBCSZK2bw+hnYhZ70/QD2WxA1OnKn6kiydVMMZX4VS+bKUsK2TUrTiKk7
         M8tJFcwmI3JmIlrFVJ77WbLq1kaMrSdbUlmlPdf0+Wwca9QKTTxO3kk42dC6zRTeqyhU
         KX9Rn5XB76NXRfqRAGGWDn2QWB/jm37y972yQBAyMuQjfkPDfmysHRVXGeDXES0Wjsoq
         eflQ==
X-Forwarded-Encrypted: i=1; AL+hErH6Or2+hPyfQS23H+v/jDIWoHmaq3wyo3oSeu8ghgYP5sz8IbJvHpnHNLemAtiibYMn2dGlDMuzNrev3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HMLKR9Gpk8+omMLzuYJtz8rLa95bT6lxWhtgKn6q7WDaR8fSe
	8FInXK/b6P0tq0E+6abUknZIIYlYY0rwERYajk/kS5j3DbDBXY0xL48hLwq6rJe/lHLOl9GAjwT
	pXyexoHKWGPc7W/RKQ1fwWJ9n0OZIKFvyJ4LrKgz70srsEnuGjpan4Et8vI7fSo3Uzg==
X-Gm-Gg: AZFdTZd2QxMEM26tyopRyvsCCr8ZG0GQOm0DrR9ZyM6UqC8atxbGGw2RFzbxsrH4uqr
	XU+1DPRGP0AqNJlfL2OINEL1Su48bUQ+AAXxFdZyT+Kek/5lgeLnvA46wyB0eGUFuPxSRk9j3Ko
	rxVlVIPlAlVSOWNmvdg4mzVCW3dNkPh1x5Nl6PDwwXiX6ScxsvHULvamtuGQW//76QUt0RM9BIA
	7A9c5fsaNHi4opQkW5vzbAFuzIiFYKdGeAhm/RnZP0KHa+YP8WsUT92avwiIHE/rKGJDvwSA297
	yMK/rxu7URQnwaZgvfq8CY81Utues6ga6PH90oRYUpVJRxAkU72TaVrC9AZaocydv0tfr/7V/84
	8DwhHSDgk0PNrTjod2fR3k0utV8BUqRu8TqMU/JaPzfH19t1Rkz5kYdX/m6/7eJHCmBKLAvs=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744909685a.2.1796916254121;
        Thu, 10 Dec 2026 07:24:14 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744904485a.2.1796916253622;
        Thu, 10 Dec 2026 07:24:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c104504beasm235937a12.23.2026.12.10.07.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:12 -0800 (PST)
Message-ID: <95035737-29e3-451e-9a6f-18528724fb52@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:07 +0100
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
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Henrik Rydberg <rydberg@bitmath.org>,
        Konrad Dybcio
 <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org,
        Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX7hHpjYg+tnHX
 1wWOJc/EGkfB5BU2n0KBQyCENSdmwz5ZiwBu7sb95kWpx8Rb0iMYLMzI2FRu7yycoMKa6vYdUXF
 V/lP6yocxm888QTxA9mzJC3hAW3AOt1n5qnpMXGgHzlmDFczs5Q3/FAv1CUShQRSk0OiLtVNbH8
 TyPoH2g/axcSvsMbMte+4UIi0LWLmZxGdH7/ZzfBE5i86Ylr8tt6J74t+CqdAFYNusnppR+CcUd
 7HPtnfEYX6gdidcZX3O8Ea8ppTeOpZpNpMLp9kAEwkk59CPMsMaSOMg7jPeHV7MSlALSo3HF4rw
 E2BCzzQinvlCSiuwkqV45d1Ui9qRaA6Gbyd444uRv+Q8e89xb/RUffijrN0AxwFbMiLL7s7hY4K
 WYMu/CS9cpPTqdqxOMPsBn5j5ACRgAshJ5lp88aI6xYg+CJuo/tJ9+eyq4e+olBbr3yahioSkzk
 yd8N/6D5JeLMvNU6xeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2Z0pipl+jKCh
 XqeKqUBukKQl52DfTlTYsLSCNHlKWsl+kzXBZsSUssyzAvvUXf6d8fQYQ70Kzsfsyn13ktzZ9ia
 fa2WF1XO/46LrpZsixJagbk6ZRunz5o=
X-Proofpoint-ORIG-GUID: 4rlQ7Aeyms7wDzXJgYanvi2qMCRrWRkY
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac41f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=iClDic_369za7VNx7J0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 4rlQ7Aeyms7wDzXJgYanvi2qMCRrWRkY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/10/26 12:07 AM, David Heidelberg via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
