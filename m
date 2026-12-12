Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109549;
	b=YBrfqzV4u6/6JKqVoQdybuRckiJ55QJ6cJP5RG8UA44yWelpk6hjlqtq+K/7q29zoBAZ
	 7kNztJSQzbl7+hNvFqnHdlVPb2gqqU8haHB9HIUgbx6aFVx1Z92Krw3wPaqBCn4wVqzep
	 6CEFr6mGhSc3E2/J249+DKxPoHKAlGlN4oY4Hi04wX1K87awhWh0SRIDKccUIEk8Xu3lZ
	 syRr7qPM3TvBCDaVjcKCb4VofFRuRaRB1NdSW+9ksQszvIOsPG6+lahOvtZk/1S0VIIN/
	 llbkS+90zdX/FBkABWHOPhTUTkNHZAlYiULj83kQFhK1+Jf/HLlGxWt7tFPDDDHezKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
	b=UXQBhP59w7g3VjnhlCyK5Zw0/I8mcFy0k0Au074yDpiH3mAU3ZBsAxIfMlH9UHv5ndWP
	 waPx7bmoldk0RdMNulE2qF7+YUep6q76rtkRJwRhX4C0lkKKQtx67wPt2cD2EZMDBqUOo
	 eoZH717hkuMpTm0V9pxGf6XXFW0tFbYfXGvttpo78ima+zcGIrOdeqeHl+xUQ9T+SN6ae
	 h1CMgCJqVEg8IjK5j9kQ4svaxqWBqdjYtZG2JSRaXQMNFO9k3zs6W6lS2jWVIFh8zXaWD
	 M1IMdRGHL8vWrivIyA4qcCCjwItY6v/5WUfY9mkV4hN5gQFS0QaJ7KhmT+1JItjk2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU02XRkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4A2jjjX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475A7606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 21:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 475A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU02XRkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4A2jjjX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIag341647535
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 21:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+zb77MAHYJyRYScTyLKNZi0
	4hkUIeEQDquFub4q4z0=; b=NU02XRkDo4sriyAVP/m3FCWTSN5Z9sMcXzzto60x
	pR3tT9jzgS7G7zJztqwqdqGAyTkIIoZXCXImy7rdaatDJ+W8Yc93V8v0O7PQarV5
	yyICnHuuw+8RxVvPlF+JNbuua6Zge6lmdm/mI2HblYkMXcsb0SxEeqtIr7wDp3sf
	tA6j0e9bVd6JDCvTxlPI7NLBfCiHJ6vZ7XVJpGAp7OjPdjJknZjpWrvg6Uw3is12
	VjRM1grIfF/76305ycCNKoIOyWbLAumy/ZsITDKNQNoBuATYDNZD5uEbVVCW3yqp
	uB598sPcY5xhcCozeaOyA1sqa5gwPqmyUl5Xnuhq8idQmQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61edb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 21:05:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so7972311cf.3
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 13:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797109547; x=1797714347; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
        b=S4A2jjjXsbn+Da7lm3+l8whf8MCxBd1Ffg2xz3BBEQvhMdFCHej3jldG5NoBEE1WFE
         vtA6XVi2CGbQKvtDJ6NE0PfXOmH2mknc0x3y6rWTS8HScpoFAy5axJlFY5olSath7Urf
         YsuBEHYKGHa7SOr6qgSWcUJsRkS9dkKnxaU7NpdLVRz/qmn4j/iWnhqAwKnGlQJLaYl7
         VuU1i5Wj1aTeMjp2zvHoNEg+bArykhqUqEHKP76iblrS4hUOTQooOfnG3RV9bRit2dpV
         TkDpRHQJ1uJCgLcrp/nh+Qwvpgea8Qf2PCp7BqO9/3IMMKzLBIWkKHhbHnbZC9gfwaWE
         6XeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109547; x=1797714347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
        b=gHAeTupbvlSU+0LURXa1C2mF5zXaNRwngr5rc/lLMW+yOkVxjDNdbkiPyX7HYRyyLp
         hTm/n+pGu6WA2emuo0Gg1EX+iiApcMThO+VmLtTwGmCEHG5x8N6Lb5Smaw4xAJ7bImae
         Bb4VZ97Sc44RFcMzrPehwasFHQBL5St2dpRDnmAnu5/1CzZB+Tk3g4Jk5z2GRlISFc7H
         OZljMPDmCCfnUnavlJ5hCW9zHI4t+CiGa9ba44t+sL9mRzHbthGpyPW56dAtBxwYn2jT
         2DfhFWYKT0jdIAtPAmNLc82vtJj880UX0LbFtj6AMGcdL0URysMt9Gfv4+XBEKZrPB3k
         ov+w==
X-Forwarded-Encrypted: i=1; AL+hErF71QAk9udUVFy/iI9U37IUTUS+SuBVdZba2N5Lzs39DMVdgFdrRRVcWAdf7fBjung4noPnbknPrCSNIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/bMkBaYq/CD02ZDJ0kw2gGb/hHV7XKBPDja51JgteymHnj9YD2
	GCJg1C0vMQyMVaG3Eoqey0CPQpTgL9+hTTbQZasZAD9MNxwbwq56MU7Bd7IoO9JtQRPOuhGorY9
	pxVaoXglTr2QpJpHWX42bbe3/j9pbZu81rS5neDVxgkyfm4EPqVaKjPMkkgWOzzVubA==
X-Gm-Gg: AZFdTZf/rV6zz6Xto0j/BSr5TnIPeWiqYlFT8Rg193yo50TZGDq7TqxNsQEWtWdTGCa
	dRKWvGWtp4LkT0YhcHU75PICD+zWIf3QnZ7Xy3Qcv3wK4cbeCct4FYUwgro7aBeQY7TXowLQoCm
	DdNIMQlyR4KAQJiQO1xvn/XIgDxOEARuCI24YJhD2YLCbANPPwKTsfuidiO01jldi518wdv0o2y
	P0LSxrultkYgZff/eOllb53iE8MPvRoM59e7MTA46ydGJFr3ggdWBcLGFlJnjHRjQHxYdp0T6pu
	TfC8/bcI+IsOy7ghvz0/77xt6ru7PAJjx8bSQMPpvW00z9QoSuOM4pDVn5QK+L7SW6o0TZMh01c
	gpq2vE3HDIO6E+a8601fLmM5lL9vSIQs8uMNVe0QStQ39Iuryc/d0gwyZSpsCt4duY1q+uA8c
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr14668801cf.73.1797109547352;
        Sat, 12 Dec 2026 13:05:47 -0800 (PST)
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr14668371cf.73.1797109546768;
        Sat, 12 Dec 2026 13:05:46 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c362fc9sm608414f8f.52.2026.12.12.13.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:05:46 -0800 (PST)
Date: Sat, 12 Dec 2026 23:05:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: marco.mattiolo@runbox.com
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
Message-ID: <kgzf3eay6iaafhc3r6uddslfupo7tsqqhjrbvgb6gimrg7h2f2@r6pfpqtyqzkn>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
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
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NCBTYWx0ZWRfX2hCvDJmkHNIb
 a8xO3HqBhNmIy9Sq2RcYh9Ox7t7G/l1E1C8bRARPWEvPJoCDLS0C/CZGIVaoLt0h/wPbZY/7CeR
 QrxAHca7WZQT6asa5yrQy4lmJmMcB16TJwaLZhnilfVMS/mAhc6IqY9irBJRND2L8hQyPEV9gju
 kZq5/198TV0B5yhrB9kJX/pb01RylelBMm5ObSi3ghRzjz64f/LNQHMiJcJ39b1/Ii53+KsooBm
 5y+sZ7GeBobfALmqAljUL8Wjcv2fdH2tetmkVBSjpWsqQA4wb1UCTB/hyv3Y+97aDRqiL1CI3W8
 oeKIwOzYYeuq0in2/GaL/HfvXtCnWLZScyM9w2jphsMxR1PlLqt53R8l+L5s3h4Urss2rHBx/5c
 pFfdMRg99Rxdkh1V/1X5adA0Bn23zJrJuEZ3SZ/6ZdyUa689/4AwiLnJ14xwGEskvl5bivI2dTQ
 txY1f+Afa6kqcbO6IfA==
X-Proofpoint-GUID: lAY-a0L_bgM2AGNSNQ5B7YwWj2v-oXGZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NCBTYWx0ZWRfXyTCKsp/4X2I8
 cZ/DKQURKS2MYpU4Q+o0LhDnxhmQavFl66n0YVj4yjbJTY3/kwzRLwnSUT8LDLRrXkmKThjDjSy
 XbUOmD9lbIapvJQVsfsfaU/AtCt9Ghg=
X-Proofpoint-ORIG-GUID: lAY-a0L_bgM2AGNSNQ5B7YwWj2v-oXGZ
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1db72c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7DrQrguiAAAA:8 a=EUspDBNiAAAA:8 a=p4HHUup9k92wg9ds5yoA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=5p0t1moz68ydotlU2Z85:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120084

On 26-12-12 19:23:21, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Add support for the Samsung S6SY761X touchscreen controller connected
> on I2C bus.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
