Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480613;
	b=PGyfPsZitkAChMp6mT1AnaZeoFxXB+ZhA61+x2lq7E0KRgvmAVv0IE237lQTr1RnJADr
	 TEbn8PiwTtEzFK29GiKPxMzyg17Um+LkmJqdjvCCULyeq36dV0MRN53g/vSSytQ4Sl4d0
	 VRHXY1rTeN4Oli9pHIs4cYqo3slytficpGAeLp4YBvBD/1iepn1glDD8OPYQXMqETZi7Z
	 GzUeyd03hlg6XCBY5c84Ld1SscDSpXGMcY6Nk1Wq9/aYfFG5uQkl9Le0nuvRHqjUURdJC
	 l1jmkd35nSH5Ic5kg3eiucrlor3MGjfOZGdoTBRnxCpZ6OL692zRiLxAujbcAG7CmGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
	b=IEqXOhMNb1I5YsiaGZTXQJZJLDlyIaRc0wEc+OsgeG0lbXcxJGw+DB+MU8UxR6g3T8Q3
	 OQIWsxIfxkZilHgRRpzTz7HFKtFxJYthHSrjDcNFsPoM2Qy3+MZOPHlXSIZYBag8GZ2+l
	 B58U0aGKpIQgkWpdQAMTM1yJdbGwUF82IttaoMr0khNcbHZ3veHdFiJ+CVM8p9jHSla5O
	 S2dXwvuA6sx4oUbAGaCo5I+mFKx6EXR8MD89h6aNRHFetax0gfmx9yNV0mCHTGBc6NTBK
	 z0kH7q1xDTT/QrM5XXOm8irAJ7ElRoFHh4DaiRbyz5xqYZ0hLQK4MeC07YPhdIzgtXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l368dA/4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BMODf/oO";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2395606A683
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2395606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l368dA/4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMODf/oO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFwQ0J1644229
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zI7/0avjpLfjDtqEugw48oJY
	acSZNGa91EIeGOt1+4o=; b=l368dA/4sDICaqnhMFPWmV2j9qW5sRLj0mPg2u6T
	COyHj6ytVzpCVA8F2rGlb1DH1qukC6Xhzzcu6rEtXZ/55STb1OTCD1SKJlksu2hI
	HhTelVh4sXxwKoEue+K2FTWpYFNd3O5RbA2j6n1qd1GWUws/V0PsijjKflOnCD5b
	x7Ie042YnzvvZI7QEdUjr/FrjpORgDLRDSMgmjP0IlBJ+RH0tXXFC5S1lvN30DlU
	+Co4ehTMrCjlOLcP5sCT7eO1d89ZNMX+5kP55NR2uPKY7CREBVgkRWHy+n6Osx2j
	ooqs149odfyjaT839LFQoaEaiHZBb3OF+tI1gASbUey/rA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvq8bbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so181384685a.2
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 09:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480611; x=1799085411; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
        b=BMODf/oOpBMKU9B1/macTxlkxad1g7iX6QBP8FlDCpr+ZyOe9GWsAGmsEh8KHt4p9+
         +Nv+jT4lcN0FiSnnkP9A5smPoMjReg40ZkBxO2uAWdgak4/kZZHxNuWeQ6UBMH+IXULy
         FqeIT8p/F/xZCnI6owBhCmfKMF0BF0t10rX+mLi4BK8qxbEMyH6QKXC3oDlXtYmDl7T3
         7ZkkVI+CnsnHbth4U4fHUOnMkBlEKX0UsVUVjiqXi6zIRCnNv02uZ3fZF4d2qzPPfj7f
         4gkDqQAYHZkcH/al7ERoKtK9oQefgCP0TIY4pVQpRjnW3ieNA3UZXQAhfK2/MOf+6Ahw
         vdig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480611; x=1799085411;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
        b=2fXPqvDikEkrS8yqwoOTtTuWj6wqApnqyR6DEUyUGwtAbXx9LqVOGsbZQ2vhgJlOhe
         m/Tp/t56iI0y1Cv7sem8RlJR2LuHQkgsWGA4yVlHuC0mS8995Jo+r7a6iCGHdVUn3g8N
         zRDipk/dNv0Y4VXmluEyq1uteNFnSI6dPmZCBqaAjInCKO3WZtuH3nwXa9PaazPt2Sli
         kGekpPRZqJUI3ktektsx33DE5HXckEJvP+rHoXtwbg3utz/gXUyJBWbo3CtLHAFoPc/c
         erydTc1i4f4UMBpOVGyzQMkErStFLeK6DDayQGMGuCbRhUjrOSlI86EfO7YZe7nW5enD
         JzJw==
X-Forwarded-Encrypted: i=1; AL+hErGATRXCIL1lT2n7gfNbXKGfvQP1q52oSr+P390h/CpND1J6UAaEoBPT81OGu/bwWVAi5BUILRXJF4dsgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvC4B1j0TmRUVERyFLjs87HVeoa5hhdVdENHC+Z4WeQoe3Y1XY
	5lucD/SUQRuLufk8WHzQZVJj6ac/4m/6GBY4bsxi+yLOKzzTQhjXB3r+JjVug7pqpSxoTKvvKtM
	xV7c4Jpt5fddqltNEgdkTCE3kNJbdBlrkNNPPjJqOSFzf9Dwc94eBcqHygG51mhqk+w==
X-Gm-Gg: AZFdTZc4PAnvSPMRU+0G9KkN0aehqFhwmzyQzKJHBebG0fjGsjU1SxleVpawq29GCBF
	LLqj0uG1y5HfQWbuSbmG6FExsk1f+/P0PmP4BWQRlt2p9ctllkqLKDLy0M6CJQMuTDqEpqA2RAy
	7/PzHxQJqMLW8jX+qeWXqkdPX0NN/Ky9M9cjHrEgxyS70+oI/4+/Xqqux7QMySxmaSbe9TQansI
	WGRD9iQbz/NnLg1S2VGYr3H27xm6HXh2jgA8Hnr+/Nq8+0PT/L3+VfXo5kK4+yCxmQu9tbC18k5
	xRVWY1qBqzn/NnGb/Ubx5dgCcosI828ntEpgEm56NaxMgPnEq9CXRTMBOXiDvRf/BNJ6ilYXRRE
	9tOeKeQhL6xntXHA27xEIea0hoH/zT61+89rw2bQjBoGf8C22WK64nuzLYqkcWgXhkGA4Koba0A
	qU/8oT8sz3kJqsnbMfmLHX3W7vNuttM/BSJXTKUYdNWm7kAyJGgxSJ4pf20z+Pxp4sMwlCkOba
X-Received: by 2002:a05:620a:2688:b0:94d:9170:ab5 with SMTP id af79cd13be357-9562c6cca07mr4054186985a.64.1798480611098;
        Mon, 28 Dec 2026 09:56:51 -0800 (PST)
X-Received: by 2002:a05:620a:2688:b0:94d:9170:ab5 with SMTP id af79cd13be357-9562c6cca07mr4054183685a.64.1798480610593;
        Mon, 28 Dec 2026 09:56:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c51c15dba7sm36994431fa.9.2026.12.28.09.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:56:49 -0800 (PST)
Date: Mon, 28 Dec 2026 19:56:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: River Zhou <riverzhou2000@163.com>
Cc: dmitry.torokhov@gmail.com, hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
        sakari.ailus@linux.intel.com, i@seaslug.moe,
        gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/9] input: touchscreen: nt36523: always re-upload
 firmware on
Message-ID: <rwqgsq2zyqtnk3ij5hkvjaguvdbsw3vbhdkuc4g77fum7setiq@puvsz4m4ic7p>
References: <river-v2-07-input-cover-20261228@163.com>
 <20261228162012.6506-1-riverzhou2000@163.com>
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
In-Reply-To: <20261228162012.6506-1-riverzhou2000@163.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX0JGcgAF/NaZW
 LgKGiypfG8vNcVCNpRWtc5QIEXQWsdHJ0BkheF5tacINuyaAaLs7OZZ3U72lTqM6DGJh4ECVlhC
 tHXm7z2Tuw4ZL1P2bb/fTfS2ByWHHjD185TwQzLpeSdFcT2GNmKoNXYJMPlbP8jqmjda8Lh9pr/
 MMkEh4tCrXTIsXbkORdqNcuHDZeykAwGb1yQsd47hJ1jGP00N143m9PyaX7spfmRs8fwiwGwXOI
 I/rE681c8ofJirpmG5K58MOu6BMpxrfMNpx8UmKw9103sWDS09nIVsUzqN8QpmYqaXGZx/bGrs+
 Bgs+CqrauDzohgIpUXeKE2ne4AxMKdxC5J5T1SeLVia30c+bZEw6Cyc3d+dQvpa0amJBXr+f2QQ
 c8yl6cbunRDM6ag+IadNkmNP18AxsJH/T886/MA/LZT+eRjQBqZSc/SWw8RvM5V8bxguQKS3L4a
 gOYOr22xt4SCCc0hHGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfXxVdeIOZz+Cdq
 IhNd89g9mro0aFkFLaMJE4UTbyBB67NyQlDONJzA06yymI5474ftVwcJjbTVoJZPWewNW5EEzm8
 7nwDkstbC/7iO5pyWvfwX/yOZ6rSDvU=
X-Proofpoint-ORIG-GUID: GgR2I7fSGhEUx01FDWIelgRqjCblRhYn
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b32a2e4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=Byx-y9mGAAAA:8
 a=QacANNmYWxhPPeJ2saIA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: GgR2I7fSGhEUx01FDWIelgRqjCblRhYn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

On Tue, Dec 29, 2026 at 12:20:12AM +0800, River Zhou wrote:
> Signed-off-by: River Zhou <riverzhou2000@163.com>
> 
> ---
>  drivers/input/touchscreen/nt36523/nt36xxx.c | 32 ++-------------------
>  1 file changed, 3 insertions(+), 29 deletions(-)

Please always write commit messages when sending patches upstream (yes,
even the RFCs).

-- 
With best wishes
Dmitry
