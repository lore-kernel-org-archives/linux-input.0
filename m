Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326282;
	b=NfrCHaTFRUqiIksxC5uOmJMNHbUkArm/Hoqv/gq7DYiFWsAdloVT46eL290/eYikEfY7
	 Yh44kBmCk6xTFuvzioUmZqYRJkTIAOVmeERcLSmdpM2CbY7XSddp4fUKDJtD3qhtsLnSG
	 469+zVWGsq46zORsWJ5cdtceZE+vuYGYsJ9bpDHVX/oQgbhfkag0J7fJYIXuxXxELa8bh
	 EyOa5rsrSbG2lYu8FAL1fF8ILBuayxrEF18ccj1vKHI0kArmnZe6QR14vnjzIM1bOI3Q0
	 +jFImgSJhO2wjVUiRg8SAqSiI8BA7lAor/lpMXtZ8OGdx8bZg7wBFSBhEGuBH+UiyLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
	b=IvqvYR0UCgl2PuW09P9Nl3t7ficVxEjnxL2zicb6j88/4gB9pp1WUVeDwN88Hln7pWt7
	 HXpK7HCAAtZZCtF3pQzEZA7daefHJ0TE4lm0IEIlmgLlh3UffbNWyuqzUeNdXNBq9D6FO
	 bOnvsxSWfanQdiD7a8eK4/GAhDIowx72f+D7A3LOcUCfx8FJQFmyp7WRpS7vlag4Rbd/6
	 f1A9SkfLkl/RbEOkDEfPSqc0ZAySUXb2ZNOczopakVJuAM3/fFWXNcvDNvcA7HobkzAyZ
	 XUNKE6WLI87IVPc1hc2XJrP7WKozzEdmlwvs265tAbMul2JhBPhWS76j8nXdEdF2XVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PNV7QvzP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAg7Hite;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB467606A682
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB467606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PNV7QvzP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAg7Hite
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2TE2433937
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:18:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=; b=PNV7QvzPMlbkN8BA
	N+XkaNKL+rAR9AHbhWx6zHqvYLUYBMtRK5tQUqAPfL3BNQcA/0PuUtXmUzSyBRQs
	cN5AopwvKt1tTQ4Lpl2Wye5I6FokMTdNCbRz/m8LmEQF+f+t08rHUEQqBnPmNrJR
	ZRflvY3bJSh3JPQwGPHbjmGK888/WNiLnK9KDDXWZqXWCKn3rdFEeNSdUnIXKl2D
	38D/Ts8ljAy/a5DQznK0AUiVisJ1TBtATPu1x3styhq3tIuPXt8+A5yhn9JNxQUl
	LqQHas7EI/dBj7HHnfm6+h+AFzcyXESAfA8kQvNYrxuP5B7fBXO+fYHmBpgH/6P7
	dmzN7A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0f1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:18:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so405281cf.2
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 01:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326279; x=1797931079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
        b=QAg7Hitet5ASBMOcbiyz1yNr6KNIG3pda5WA8Z/g/7CFs7b2HLxtOtPzqvTspIBc+h
         Ek3zZl9ZNWuuymZE96ZoL+DxXNdQenIXdbMwhVcQyzQNRfnAOQRD6hnRVMlChodfspKU
         sik+NY/yB4J6BGmssmKMwaRYX3mGTuDKYVpTo3Wwl2QD9/lGeJzy7ZfcVaSvEgd3LdoN
         dXH+XI7wxyFTBPXJMTnJ/M4xzqPvJRAbfq272xqewebZARRw1DVDHDluVp3Y/DRaL0Xu
         zHFIf9zrwOCxl4ueFSmX+ccstKwdxO58eJFnvbMfm7TXk8LnTRV6kwgoNP/JRx0I8icO
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326279; x=1797931079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
        b=NvLiX7LSXnsikXewJDcto8nyPlJTd2K4SHb/tABJHgdpw3OblPYQ1WOV5tYqmrPaYo
         bKvBdyVfe/nrGjx/kMSjqnX72fB9oWExKfIdAh73NTzm7eWr0ZNN4pyhwCaApq6orOxQ
         4sLkysFfWIe6qpOHY8o+rhPkgZerzD8u+DFH9dyj37EtitlYQhJ6o8Y+xK5nily2VIOU
         cuL1+ZQ6KwZGtg2p/jIjJtRA9ieQ1U9di/b2Iu7n/vI5uQee42RcVoYG7PZ3++bcxqyh
         lWSJXx2rQgtqNYETVEq3cAp0gwUD+lx+LdXuMsIKY++V3ejRR6o958mYp2SbBK3zR2wk
         ntOw==
X-Gm-Message-State: APuU4Z+LSox2/N09Vxcaib03ePjTglBDhX1h1PKp6NtuGHSWi9f0nRKK
	imfRYQdUyhEO/tq+1hLa+v5LvIaQJ7Alt44WhisBS3VREz1b0oUFWZNySy1L1RhTSkHfcESLI3A
	2HyxF+sFuPJjsSOwq9TCOlQuA1klqFa4F0ICVQy5ksrHJY2T1j3i6ANHpbfhLbdmFrw==
X-Gm-Gg: AZFdTZfszMmbXGa93OdE1kH575ywkZhJ7LLw9kA+DJjzo1hSJQXR5su+dCN7heWUksz
	rDwECod713YYEw9fWpVDwva4TrEfbMwVXnCUR85LMfF5PvKPttBWTc4SmsTdXAjd3oaT7LO0bzJ
	oQA2Pj79hsv+1zcGABliP7ODeS1GxFdqJCPLABAz5CugROAFAVNJwIaBBvlP2WHTvmWtrgZRCuN
	e50BUXutBA/TTZtxfXplySmIJEavPz1Edagp/akfL0IMD9eh1wOueaFm7qgIz5mrxBQi80c1wtZ
	LiBCjrRSKnvjo0Pym3mf3ESW2bWKIBHExkRDQrdr6dVTd1olPMsVIuWkUZQ3mNXN8LN0n1xutBP
	JoVoIb7tyjSghIYxZahn4ZBbDvHUk5Opk1aG2tpUk40qNoHUWf/pybMuUGVcrtkLQN9ciJ3A=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr259303781cf.0.1797326278864;
        Tue, 15 Dec 2026 01:17:58 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr259303371cf.0.1797326278248;
        Tue, 15 Dec 2026 01:17:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm35420266b.38.2026.12.15.01.17.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:17:57 -0800 (PST)
Message-ID: <c77b1a72-ef21-4b8d-9f8c-e1ba91dbca54@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:17:55 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
To: marco.mattiolo@runbox.com, Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX9uqAQXBk8XU8
 Ntnb7ee2iBk4pNasiqnpQqLqNFssyWp+ZWU64Iu9F+8wX5kb/XRDu1hfUk9ULuRgUzXaZJIPDW2
 LOz0FHw6FLVEZJxcg5cfgaqIt4QaIh0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2105c8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7DrQrguiAAAA:8 a=EUspDBNiAAAA:8 a=p4HHUup9k92wg9ds5yoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=5p0t1moz68ydotlU2Z85:22
X-Proofpoint-ORIG-GUID: X1zBJxpGNaEu9m5ljF4uFp7QKXe1h-Tm
X-Proofpoint-GUID: X1zBJxpGNaEu9m5ljF4uFp7QKXe1h-Tm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX5o1PLtbHStuE
 8OLgjr3BmQPtX0/A00uJJDx5c62SAi9d2Zeq8Jui1vDhuQculm+q3hzXM6SNxgT1teNZCTjkqhy
 oF3gUv1bk4FQfgOVSacQMmb2GBLnU86kOzEO2wx0L5IPgkelvq5IBcSx/UlzFLOMt925VINQUsb
 H2ta/iiLLt7yGn7IgvkrUngo9eZ7WsHHzQoiL/ul3v7JYk/mpC1ibYf/o524Lg9kb3hZWuL6uMf
 4/XdWv11+rOCEG9A9r/iJNpIAX/eNLaS+C16dsFbyMQamXu77pHtIVsanAbi3MfARDkdtCetU23
 psATxWS7Z42YYgff5ezEhLQdtjnSji7Dy5iqgKqDof1986ORk+EuoV03oxtOR0AMhRoSlrGJf1l
 CSOfwrshfabFVkiAdU6EGPg4WJPAII/U7JaF/Mo3rS3KQfhLKdvNcADF1Rw861E1QMQBCYQY8rB
 OhW1XmvEb+EogT2andQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/12/26 7:23 PM, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Add support for the Samsung S6SY761X touchscreen controller connected
> on I2C bus.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
