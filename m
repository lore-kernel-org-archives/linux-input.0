Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998046;
	b=kNPt3RwjPcypj4/2rxebvS1ZZBXiklvhPRkIG5Ohx9OMhx+Q1S8fUGry8MiEUNLGscHc
	 dzHv8FQIgXtbgDBhiI7Fijz+vwyQlTSpeoVF4vRdqimSrGFkCorPQSYvEaE6qiBsbnzaN
	 JQW4K2L4NiaC7AS6Y1zPMShOOJ6Mtn621iIKjQxQNCQRZ2hVyZz02d1a2WGlldElVry1I
	 mm6L5PZMUVTDQlZnlsgXY5GZVurKgfP8VKAdLNqN73eFGWCgGPRL98V3SCngkjbUq8z/V
	 UYjGZl1u+IOgaSvjgj+Qfbc2WjsWF0//rcUFMONrfq0cRDo8Apqd60h2dTtzLCAwNeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
	b=EQ4YqGgJJOEozL849lLQut79nZGgYFtf0Q1FaSrZrhYAjzqV+U6tLbS/Y2QTEhVyaCFM
	 aLNmX07b553nYePBfmsTiKEtcFDTrwd77k7VwF6g06CkRV6tV90cSjY3bu087rQvCjzJx
	 cFh0nE9YN/D4DlnVSmz3XsTIQUcvmNIwfAvQUY1CKpUCVKVBTn7HCsS52SHsFGvivWDb9
	 qIc+7wlRTPwUugT+JNP2Z7urhXeVI6o5URI5/g+96f5XgOWlsqvuBuAydZPE4RB4mYUik
	 Xdl2DvX6FyiXxdUAGKo+Qoi/QY44MEpud8cGYZJQuiEufhebKxYt0Kg2wqGJm1wUXoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF248606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF248606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGQp3115560
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=; b=dn5wora16WVj82JR
	+Rsi1qOos0c/2ZkULCo436uRfhS+wFohQs8zVO50X7d0FRKCB7q5mH30zlHzBHpH
	IHWh3kZbVzlnarc2CfCIUUZLlcUJH0W44fLgpqYx/dgWni6Qi64cKD4tom45TWav
	2Qj6ERFdHeC2/AmSmesNnWb4zuC9ClEW1S+nr+lQfyFtitxTRLy7aliR3VVf93zH
	4PZCqNDwTnqaFuOqZ0dMX0z+nM2wG07q8n3TzLHpyxULWwIUH9jBWKf8FqsWesvw
	GpadnuLI2z9GpueMM50ExhQNTovIgeCSLk5aFepCutILJuj7ALhh9qg2Z6iVTMdE
	1mR/RQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk8r5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 14:07:24 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so51245e0c.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 06:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998044; x=1797602844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=CkpGNGAmId3Ohb0h/DDhOiulzJxNtOIkQLCeh0Up0UcE3uIwNSX2ikIS1mfCVYnyjO
         ipZYgVJbEhqXM91+EdhUx4MYQ8vmHgQr8zbZ2SGwqcauD9hUunF24SDyEmTQzLA+Kw0L
         c0NrDN4CG1r0ZNZVKDa/O5OYrybPECOIhunHciuh2W4T72uUSvC8l8UdRRmzrXPL/+F/
         VtY/Sn9zyZze6of8Z/wW8CqeaWIzpxPt0gcRX+6A0ESaN7uiGASO8rjEHq/ElK7UT2I/
         dFjKcuCJ9BSUtVsvX8LDi8/tLC+6Q7ovlN7q3/HW9Nr7CUZN8fJnwJQ1K7/Oo56pg3OO
         S36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998044; x=1797602844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=l/62/1iR6fBgG4KZShbGDNXLFUNMFuVgW8NjD6OorAtxNCUIzsZzC7gnHzDk+Qli3H
         QFsFmgasC/71u0OSijAXirZCe0xPDxMx2aJrTuOnQvGdzKbyECOhM/y2220Dt/kz5am5
         B1WQcJED3v6b4GOgtSJ7Rz4Ea3FC4mEFrsDaK8r+EeNMDj+/E+XSeRyXSIWRu3gvxuT6
         fjLb11vlr9ImflG9c9GL+QHTsH0qScN7DhsGCdjtt44obBy8iMbNMTOPW3e1z6++B/9O
         D+iaCdboneT194Vnq76gCKIC7vYQmA2mDDXs6XrgkV+wHkcyb4TB/0XP2eG29Ub7tGPy
         7j0g==
X-Forwarded-Encrypted: i=1; AL+hErHO2gtz6QLo4zuXB2YDKAYSXoSEatrUEj1ApsUPyDDH3U8fRp9MVXBC+3Gc8cFK7rPMCcPy+HbMENGYRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMv/OV0OuaIV/FCjQxDZWR0UqUEb2eSA3/TXTd4CfgGabBH47f
	3lV5v5YSiGj2RKCLvchSgFqfVAE0D3q7ZRsYksGWLmIXfkdcIBU/l+wSuo4qHxsqvbjspUTwX9P
	4UKnyztmVI0aLukUE1VTY+rQ5iYxjNcEqr1LtJdqU4oYMLNEdVgExvIrWtrPJvLeZZg==
X-Gm-Gg: AZFdTZfVbSrWy72uU+OlfYtrgMywa0yLDF7Xz5TVUDTCgKud+vEiUbmqyZOJCJk3vNV
	IkIoSMpi8hne9LkSslJidyGUOsyHCxYCgKwjCo67Ka30/xZxVZhc84r6HT2qKRIOJePP4pHgrN1
	PCvG//OqGW0VobEdWe5sf9kmsWXhwfu0qB71bw9du9uDfPaWPBcCUGx8RkgMk0gxiHbYNSREUvE
	J3G6g0Rsxi0gz3eNbOfGKvyThWCkl8/h66BjMVrB4n38sFBBMoTuOEbfBqjYXzFqESWk/Dn835f
	Ucma3Kij0Fx0LSiBF2eSJ1Mx9DujRM4ZlgyattXiyQxrvdWldOV4lImBZ5gbYQaeHSM05RY1Cjv
	W2dCv0LsuK2xPlAJ/I7VG5vKdGogvHc6TtuXbFgxWGeaZWQaRLsps/LT7F/uzAS4sFfUstpQ=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769344e0c.5.1796998044116;
        Fri, 11 Dec 2026 06:07:24 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769244e0c.5.1796998043418;
        Fri, 11 Dec 2026 06:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm82099766b.35.2026.12.11.06.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:22 -0800 (PST)
Message-ID: <e7abd6fe-ca49-41e6-9762-085ec9fb38e9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:20 +0100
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5y9VQBbiNCf4
 wMvj16y/62cYSCRVR6FMhQsht1NLjBPR97LiAmLQmOwfYreKU7i7MfMZgEoeUMIGDccZ3tEtrev
 gmcdIKLdyTGhY27bX4cgU/1ROdXYJRpp6aiAAs7xmQoce4DsbyrSawcArfW4USb4qXWYS7TG9D4
 aiFuQcl3wuO0ADByoriLl3gZPGyKSY2phdPLjefshx7kckyS7Eyho1Un8jCCTXgQbOff0a6E66c
 3nCN/SnVdcUypciQnk1PTgCHb2rr/NEliDRzEu/iP9KAb0Up4lcIYzrqT/MWXlFTy8CUfwBw1Af
 NA+5PC7fjM5ss9sbyFiFoSNeZevnZP0kJVa89+WSA3bNqH4PsZdd8OtnChlODQKvCkhd7i19Y4v
 sK65m2Ys0csT2kGp8/f0YWRh6065vX3IQkED9SlLB+hGDzDNe49I52COuQ7XnuHBxJd/Si1k/Sa
 Hx8JszlJ6UnZIGst2eQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6m3pR9Gt4JeD
 YbSTTt9LMiBMy51gZDlkpKPxR6gtKMM202bJlHcEvgt/mHUg7vPZr7fgkuH3Tk45dX3CSrVmWz7
 JOPHYR6b/xtryvMtzxOwD8uBMKak58k=
X-Proofpoint-ORIG-GUID: VVWYnuMpB3YoiMsL-oG8BnHJFLlY_dhL
X-Proofpoint-GUID: VVWYnuMpB3YoiMsL-oG8BnHJFLlY_dhL
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c039c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

> @@ -639,6 +700,14 @@ &sdhc_2 {
>  &tlmm {
>  	gpio-reserved-ranges = <40 4>, <52 4>;
>  
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop output-low from both, the PMU driver is here to take care of
the GPIO state

Konrad
