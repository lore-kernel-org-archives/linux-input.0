Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997960;
	b=vJ/+YCldRpfTiarneh2uVgJSLlJdiLcwPIHP2Ln1E/O7EA5LZ60xv6xxI95a8Sr9eC9h
	 8xc4qt4hUlTtLTfr1iv5yBxTqwbCVObssfVOf4VUrWq55IRkKlHW7N7MUa8LsHmqcKvEw
	 MmAJPShLU+7cUkzxBE8EhM4TRnHDwAvLVDDQcK3Gna0N91J3hvRKmCLZ9FkEd5eHr7Er3
	 ivQBeldWwSu+4Fr94u4FmW18WWitrhaED5chl/9s/JVcKsN5YkDIP2Wt76GZ99JEWaAA2
	 UmMVkDTUc0rlr1C+CzAc/aFZWYqOk7hgFzYKZR1q9O+bejrBAdTmVl28WcD3egrPmOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
	b=ahyRzdLUU3yXPS/U8V5hGYZR0T17GKKz6EGZz2/eBwgCkE8XMGbeo1U+Pn/2vHFe/c8Z
	 oYoLjkKUXrTM9KehyU9HraMxIEvjHPooMxG/r5U40yAhAlnvzBbFMXC0vhwO/bOVA9AkE
	 2um8IrtTcT95stjZ1slp90m97FUD+1gV95x24hkMKU2EM4xIEh+odnCKHRsivC0/rIW/F
	 ZaQsWuJtUubj1tWpx9S45wA3Wk+YXU4aRcmEq1wqYNVXDAtVQE2EswgoGw7mLmPtjfggr
	 VqN9eduYehQav5e9ujAxz0YpH72h8k7jgttiyFuuJNoDVS1EI+VACn8PEXGgfYtBQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58535606A68E
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58535606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pX9q2019627
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=; b=BiPNpW1y89dMGND1
	gU8v/aPDAh4r8ae5zWoB0+8Dc/bvC+nEld1x+I2/cleVv7ksNm5KpZeQ2bdxjE2Z
	l25RgVJ25ZIjvv5qXMO2oTttJ3IQF1S1vj9CT0qADTlSnLEO2q/kEc/c8LCc3198
	P+dbqYmMHvcWDR6pbTOOkxLLgl7ceQBtRkecMcHqCbefyiYa3CdnrV58C0d7hNjh
	boiUXiF5AmKKiSIo2pPG1zVycpMB6EpqYtQRLnN3ybscQCvG1rGTxHUe6y5WZ4zw
	wf48apiN2x6VVtuFh6CpL2O9OIxPyQmLrlAzEQBuCZmoIY+dqHHEU2eLqwP0MzZd
	l+MZnA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ujkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0282786c5so59367e0c.2
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997958; x=1797602758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=bVSO+xnghMKNnWXLlhDfsbvKJG+lBEC9eHXyepoqNw3ueVKFEMJQ7/dk08lU6fGHEf
         ioO8FkIV/WVFZ8NIJaOQXjxyNoTIaH3lCrmbcAaODIjVLjHC3BtumvDjlMi1P+daWbQ5
         8VqWJnyIDVGbIqcfECm9XVeMPJMSFaJ9lcLeMYg/343nwy7XbFUeMLNwSRdBwwe831iL
         iCN65nNPOtAkrP5L+N9os5/C9rzWgdgi+Ezg2Po+9QIUIDCoHN0LrU/ThZOKPI9QbYZ8
         a7mCltwdCuUCeLgqTnVDqsDjJM2A11L5DTFC/SMBdVbaC3Hd9MnC/W9wflONUxIrx93N
         kCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997958; x=1797602758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=kXe0m7AeOvEnUigNNNfQBE1vmzmqmscDXVPMyzhCTjnqV0IxyluJ4qDZeIu7JhUKmx
         Z14d9mAvNGFVNKw+wghzp7Pv5b8E68k9DzPHfmuOAzmvy0Jz/ALUwLyWpphEt89R0d2n
         G006YiNjtQcRv90Hcz85ONRI84DdYTsXcm1m5N/gMphdivoOTSWDNWXDrP8DQWp5QD3x
         CSbydQ2YdQOIqoNAq/cXC1fzjbw4mppIgq/Fvgkqsq+sO6zd5Cil07XZVJ/Ese7EZlBH
         Vpo0DJnNManI1s73argY21nU3lyqTY+4i9LHKyyZGsz0K//4feg4EQHkAaXqI8eLlHo+
         BkFA==
X-Forwarded-Encrypted: i=1; AL+hErHUMlEDEo0oyKMCxIt+S1OGW/qexo43kPAfmCPVK+MxMLfMKm3OpW8qvneIxtmTvniZup9HjKqEsCKt6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQPAQ+N8LWyrDbEeFn2K4oh2B4fxNJiUE/c+Pzfv4PBSWx4Idw
	VtBpHOiU88RQD7uwyUG6YB2MiUzpTqxZY+L7SKvQh1LJlflucpSgWpDWANvz8rrSUv2AyBl4Mq1
	BHHUpJO363uxP03/pc6ohVpgHOMhlY++t7NVo3MJIR2ZY43UqNdFzgebg8xTG9127FMOZ/sl/Lw
	==
X-Gm-Gg: AZFdTZfjgs3Rzl57uVUzkOrHT+58HYkWlrpx0Y9iduNy1a16zaMuA2jXKHfSvd8zeW0
	DTr9ExepAIV+it7yZ+KuybYnwe/s3F/R1NhwjPLsSZKesAT1bO+xm+XVBVjY4sZgE3aOcnEc667
	//O4MOPpuCRATyXAggh7wqL0Ncxf9aYEjj9mhLeT10ENQhUa7WlCEZ+PX7h9B+8NfSDowbUhxu2
	MaA5oQSXM6nWW+8vdqR+u4/rquE1Sf22ToRg2t2jjt3JoLg3Bcut48nrtgdJG7p33zvlOmrRvFP
	3oI1ab0B3iO76R5xbi0KM6hNG/rlBN/4F5qM5ustrUjlb2uHFM5SpBFS3btJPd3QItCObk3jxbA
	CJxo5Vhnq2r4IW/2PJ8jiXWTB59tQ0U57O9WInd+8UznppIseK5bgsPBYY39ra4gD+5TbByk=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760288e0c.5.1796997957662;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760231e0c.5.1796997957167;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm83371066b.22.2026.12.11.06.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:05:56 -0800 (PST)
Message-ID: <e0c66fee-addb-417a-a2fc-7246d161ea26@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:05:53 +0100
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
Subject: Re: [PATCH v2 07/10] arm64: dts: qcom: sm8250-lg-timelm: enable
 SW43103 panel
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
 <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXycBn7RkYbPCV
 yDZQn6OMoGC2HiUximhw5AAq37N0laGPoM01HTZrOeBMxCRLiMiZzGW0NDFY5CbPnFsUmZJhAtJ
 pYR26IXh3QyYN2AiOwMLHVmBaAbSdk/rNuvKsu6PP1cMwMcNYHr1FJm5pUiF3xq3qHyHIELaJVs
 Ky3I9tFiXAxu1IeUoH8CYECjzIqTkRJUD+U41e07UyWNYQ2kx5Mv8DU3J9wS0K4tt7dMZo9Gu9g
 jM/iqh0l8qr++W0k38ywgj9QdCgseyCr0zQpJSL/FMcRfvtBK0Bj4PXyiAMqdLVFXTzOX8B7Dop
 BMsi6AgIgH+2qfg1YehwSnOHA6JSyc0lI/SIs6rxZu/xQN3hAmIbG+cPbkMbLF9dl6Hj3zJ/4dO
 5cW56P4J02bcVlKCyw/z3QbIbLC+tu/WN9IE8GFyThM2XRxHw1qQYBX72ATQvzUpSGFEfMVieRL
 Poq7k5TSDN1rKYlA0EQ==
X-Proofpoint-GUID: UvLQHhU5xCn9--qfxlL3yWxw_XEtDzVv
X-Proofpoint-ORIG-GUID: UvLQHhU5xCn9--qfxlL3yWxw_XEtDzVv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX5MuOyi8+2giZ
 U6V9I0gGkElN7wqtx4uQWCvrm0kQjddy1tktmMTuKt0IJuGYCwubxpvKDNXxI0gCBESi7oz5uXF
 VKkaYwQGPnqk7k2O6tg4Ewm1eC+pPvU=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c0346 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WFEntY7N4bXrkElhsh4A:9 a=QEXdDO2ut3YA:10
 a=3e4dQu4VzkYA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable MDSS, DSI0, and its PHY. Attach the SW43103 panel with its power
> rails, enable and reset GPIOs, and four-lane DSI link.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
