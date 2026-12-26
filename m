Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265698;
	b=1QO5lflClyelqGVzktwgiEd4wjFExH3ErwO/jXYRhs9Qj7QDs18X7G5FbClLZ9rTIxVj
	 xbC9Hcl6K3ILsNule3pR0rsO2OXpRv/D9NltOhFMCvLWhxveAN4yAyRZHy+PPgY70ZhaJ
	 QopGmghalS+ZuIq7WhN1+dlTVt6Z4cZrIRSYLwy9RQTV3D3JpNwc5QwJCXdPF48vtuB6k
	 6yrh7BpZQ10JFBexusRziY8KTf72PCXSo3CpzH4VP7Y7wQfR0u3eNdUEs6vZENM28thoe
	 Y9xK94RMM2tPRIjQnQKDpMyRohfDNTA1Nh5Mhnpyet7uFCfIr3CAHyXqMvgXBp+di/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NL3CgnLnulLrQj//NMk/4SSzDjZD5NXq8CtfsVfH9Cc=;
	b=IYW/BXjAhSXvzUcViTpqwBtCTSsuKvcDvMWrstN27DyeOAtKRyjjkrTfslHIk437DqYl
	 QzBwatf7IHJq1Ziz2W65KeDkR763qztWhX5gaBOm7miu0vjblODJT/k2q+W6Ut39SGSIc
	 oKENZcxyEykxYBOJqG3JuM0j6VVTdMa6eiX0dMRcwpJgA0sVnCorNsJyWzGdm1PvbjCEF
	 JIrgFh+40s/vJ4k7FmNIwQ+/C+n9w+kl4RoI96hStY0W6thC+yQKnKHg52sxhZ2qpqRFG
	 a7OQh0LJ9+MvNvz8rq0Jvtd8qwa3lxD2cRhPt/KdOZvUHaD4+AhzXGIb0mtZHfzvGfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoY8RHQM;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2983D606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 06:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2983D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoY8RHQM
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso6405898eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 22:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265697; x=1798870497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NL3CgnLnulLrQj//NMk/4SSzDjZD5NXq8CtfsVfH9Cc=;
        b=HoY8RHQMT1wUra3z4mXpYdn6H9k0F2gBT/sHHHX5awU8vw62AeCE5U0djXC/33QRKY
         pPMPt6DZ5xkYjSLVVke8Ewe5MD/BzCnq7sFXEPW8UKtgeSo0yVXF2UEGHPQVFXEX0Z7j
         mwtXLEa40x7Rs2yqeZd+P6gscNbwOXSmmaYQfCmA12YmYItGMlSVya7trX7mfFq7ybmH
         hQ2qejJV2m7pjOkDMCe0k2dG1xhOitN/241LQ+8/05T4I4KwXROJ7A+0Es00aSVBegTF
         UUHzsfwZdNZFXi6/WQ9axpHwGOe0XgxPP1y0CEf0ZbqgsPelIc8t542SgN+kf3+1RBn0
         b09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265697; x=1798870497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NL3CgnLnulLrQj//NMk/4SSzDjZD5NXq8CtfsVfH9Cc=;
        b=XBCOcu+GVPh3coHdpYB+e4R/qdBJFWlnIfJ/qLxvA0q3Os4i453E4LaKXG3O7GxkzB
         uSw4N9EhwpQxh1ES880o8nP0m18D1IRnWM2f8t3DpR/ak1iPQhsJddENzs6N4gE/HVZ5
         Hnpgx5N3rcIeQ/DThMehFFl0BLotfTB3ZHkOINkHjJZPKyWCxVGexThv5EMju76xVdss
         CSLBVzHMzsqkmjd+DzoA4gSHzBSG4CawrB/TYeTjtQfiC1qCSNIlZDQ2XGsGrHZU9gO8
         ekhulULGpzFhn/HuHeexcGjdJmUWNykHjl8a8A8sO7r6t113o8d4EGvV6vityVQB9g6V
         WnVg==
X-Forwarded-Encrypted: i=1; AL+hErFYqtpITFKT/J80hlf5Y4Ie00W96l+Y1N5Nyu9j1U7FwtCz+V1E9pUECEMaJGu7xxkrpv3kTC4Ocb0DYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxvL2xnEOFePANG/AVkgrdaXlS/+ExWRqiSool+hMoSOFhoVMO
	tXBbPhhzsLUKA3ZCBUJ7xQbqH7cukofGHTuoORp6Y+tXXLV5NqXM6x9p
X-Gm-Gg: AZFdTZeYLwKes/Zor+xag22Z19w2FacZTJKTHNGeaL32xfDj5Z5yAVUtkIHONtfu+ZW
	X/2PPfUMjXRUBMW/RgyPg0sf8yIx1M1CqndBfgqem0xOJ7Libq9HxDQZW00xxUZiNOE6QElxPLO
	Rea5mb+8fCnGN9Uq+HPAlzYGbvB8NBAPMs+DYb19Q3QKNcJMypHZsvkZBuGqhOr5huDXJoTmLsU
	Khyyf1VoRgsw6+wOvcFtzbmK8zgOl/ItVWKBxlmwGVECs0b882Kn6Ky/P3UEdoOYOit0mUnL2L1
	B+GX7mbLm4UKhyu+DlG/H6G+pG3PbpKG3tlYHVN3uJ5ou2rj92E5Bgp+B+g+gMghTFnjjsng8Qt
	4BUkvsOci96XUENdwE4nInOwMLp0JQy4nr9FEdDTJWNj0Rwb1nCdLO0Sc7UvxYHPRnWTQaymn5Q
	mOuR3CvQBZpZfZE1/9PKFl3ymLtOvuNT1OF/vxg37DckNzEO/64WMYyeHGjhc8OAP9BjOM/KR/E
	eY+THvziW5zBk3u9aGh9TWJ4RdiNWDVEMgXEq4bthfCX1UgOo3dmngHGtxwbuu5GYNEmV1nJWso
	mgNpXO9yiN5K3OoSO97wt1087LscI9bXZoMhy+ueZ0eUwLnGALcffCZLHASAcLTzHVVso8iUUTk
	osORWZMLEaCEJf4o=
X-Received: by 2002:a05:7300:fd0a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38b1487b239mr17519253eec.2.1798265697267;
        Fri, 25 Dec 2026 22:14:57 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm36669199eec.16.2026.12.25.22.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:14:56 -0800 (PST)
Date: Fri, 25 Dec 2026 22:14:54 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	mkorpershoek@kernel.org, clamor95@gmail.com, Frank.Li@nxp.com, 
	linux-input@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: input: touchscreen: tsc2007: allow
 standard properties
Message-ID: <ay9bWRy-De4asbCO@google.com>
References: <20261216080848.1381645-1-andreas@kemnade.info>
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
In-Reply-To: <20261216080848.1381645-1-andreas@kemnade.info>

On Wed, Dec 16, 2026 at 09:08:48AM +0100, Andreas Kemnade wrote:
> Standard properties are required to describe the x/y range of measured
> values, So allow them.
> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

Applied, thank you.

-- 
Dmitry
