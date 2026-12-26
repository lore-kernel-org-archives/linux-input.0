Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251561;
	b=NXFcWfgYbO7jyPeYckDddx9vlCI/2G2vCfWJxCZEvEzGtNnEH12rp2KG2GsvgP9WlKeP
	 dmzCqlgQgsDc7EP21+0/uzUnnjUMrNLJnuIHLZQoKHddJKf8ha/1Dc90NiZ3yLkI8ulrs
	 asWZWUvz7MX34Xq8qUwuH3BBawqHTEvxyYnwcfO3870HTR1cZUv4VghFnZ74G07PJvNoi
	 vnBhCbdywrai+GF9wYpufAczIX1JlETzBJYKjgd285ITmneG+7uox0vrBiA8i2zfJ5XRS
	 qMIcWW/qvcliSEb2g1JSaXCxfoteZml4m6fIbv3tHDRan6Gisag2hAu05KTOstayCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
	b=i14c0J6Vieurw5kz33Z919KzoO3W6Q0H52zCXa/1UKNKuILXWSXKITRgEpWqhqmG0cox
	 EIB/tjiVCJZ4Z/13u/ytaBxBsu3fZLNIWeKjzJe6GzNf4lZAOIOn/DrJ89pvQEaiykGnZ
	 sxSsE5tBOkNFuVNdnJvK1L6FVSnjTzVbrAs+jlzkdFyDgIzC2My/9FIP0iVu1Aj7QWYXc
	 fBsZm782rj0xWZXTvAW7iVyR0QHBi5pP2ux864Mf5DBihGonfPmXkn5TXvyU3LBzLKxo+
	 EIG3Xoce++9NP5zULFK2FaJT2hwcg+AR5L/PMkzAqcE75He2PLag/2n8/JNXfJVYVng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itx4r1k6;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5164606A322
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5164606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itx4r1k6
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4000750eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251560; x=1798856360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=Itx4r1k6ZPb5G7SuaIdFYoRfn3rkqLOZfFeCST+5pk2wtgy2puE6b11Z1mZcuwWwTg
         SxmZI+31ZSST7qFEGcX0hE1OnLrIUb4fMRe3j/JWxUq8yT/yQXGjdFfOi+vm6y5FJ4lV
         yTUz2c8tZ3KPDDe/d+gy2RaklnADSUUB5v+g4U5yJH4d0cNDuIKFm378lX3J8WyZ9gSJ
         +gOPNkJUDnrqcB+C/nDyOlzoNHqifccXywkMkXPwDtH3YwTn4AwNrn3j0dm33cRMNYNE
         1J34PkrznkLecGiExuTiK+TlDiRmro0dUTAJ2H2G3nuyUB0sgh60OfIJSYPwzm0CGpra
         aOeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251560; x=1798856360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=GUb0dZzazL27ptUBsS2wfiGuOKvKx8BIxmUGzINqynWJjq6sZLs00My3OvEvadQWq6
         ZJ7SnoX89vseOl9/8IN5asfAdPZLh4z5O8v5h6rr1b+Pa57xfOwk9G9KYrOlUMvIW05/
         R1RVDRVJYYsjp6mBWt6xAWftwLHtvC5/vekkBT2ipxW7eq4Wa6CTQRY2Ftp9gpSbZB2R
         RXNgPyu+qOo1qobsQj1DfAnmLf2x590C56rUx4C69lz/DEweNgz0snEjBixJAvjGgHXk
         k4vCvv40gvoAFSsXerLeAY41b8D+Nwx+avP11PuXQjkH5ZEaqaKn1R0iBB204gq7uI01
         FJfA==
X-Forwarded-Encrypted: i=1; AL+hErH97BQ9EG1QKLNzb9stNr5C/l2m3Ry8c8pnol8+dXJIlcuj4f0tnIAilZfJSdJHLUbwOzNPhtuhT66ixQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEopvR8eXvEMxNede6nvdxUjlo7e4WAK7np/NKEYeKaFwG6gzDD
	KRVg9nM16DQLNZ/EjX5UdJdsLuG1B0WT6ee8m7ia8r9Hn9CTUd7nJKli
X-Gm-Gg: AZFdTZdQ2ib3ycYmOAt6PX4DBqWZfLwOcwiAq9cx6Gb09/kkKIsDlAK203NKtLSHSFY
	jXeXTTBus/mOOeHsnqfCeitIJ2XN+3zYuZyS7PmwV+h+zcNIXLDRnYo+AsNwYOLXO7Fp+uLu1dl
	WcTo4vZ/EfUfAJbuZOHvARELfnB87KtEPsVbUs/BaQKrsAHlCYH7SJUg6yIMgaEY8B14Dxs5L1n
	pT52tw7pjn/1k59Eh7M+tvY8TpF+T8lv+yDWG9vdVJlh7pq49I9Yk4MNg+P4KoKWI1Fiu98rL9u
	mVz4qVcKl4B9YzZXU44hbwjE58H6rSzZo5MMiqVab2DBZ+FSHQem8vmkaPkQuLr/ytl7klsi3AB
	WFdEVNVYmYqbMM4ZZvp/L9jduXouLOP8UiyQzBecNy/z3kyuSmcfgcLTPck6u0k2tQqSXeP49we
	tzjyRSf7fiUnI9Z/PJcmhw63XIhNHujvRvEP6Ztw6aXohdPGS6nNIl0y6/duQHFVw1ojgK+VXaN
	fYhsohl66mJwLaDZSVY2loPVexNqTUS/WnsbV0x3ht5hhAwiL7QLGRTDpnRttLv18lX2ByL9HMl
	hZhyvoDal+m1gqB3biVNqQQ6dYAtxVpHDtwZFEn+hfl4ZVW3/VPwH2H35624b6WUBo2Nm/HT+i+
	trmVd3xUCctdUYnhqchs1dxLj322P5kfEgQlP1A==
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr18403955eec.8.1798251559785;
        Fri, 25 Dec 2026 18:19:19 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm41989238eec.3.2026.12.25.18.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:19:19 -0800 (PST)
Date: Fri, 25 Dec 2026 18:19:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/5] Input: hynitron-cst816x: respect touchscreen DT
 properties
Message-ID: <ay8kIMl9-4grVrQ_@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>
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
In-Reply-To: <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:11:28PM +0100, Daniel Golle wrote:
> Parse common touchscreen properties and use touchscreen_report_pos()
> instead of reporting raw absolute position.
> 
> This makes the driver respect the touchscreen-min-x/y,
> touchscreen-size-x/y, touchscreen-fuzz-x/y, touchscreen-inverted-x/y
> and touchscreen-swapped-x-y properties.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
