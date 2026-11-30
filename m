Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017347;
	b=PiOsBFP2C7E7fVcLqU8JEJwpyfHsFHzQJaZZHEfz2ZKUf1PnG4INV+CAGTL7+yLJW2+h
	 wav4pGWnGWilvNpv6oCf5XqhgCeYs2IvCgV0Y1r93WKQ2fC45ah3EoRaOlbQlVuH1MXPn
	 geBvYOwZNyzCNGMZg+MW68tJw6Pb1PNM5wz+7mlReklHWjxOLssmz2CJWom/Y/NTl2rsV
	 1QRjkAgN0DYEA6cGFqwiwipi9g4RylIkE4NjoREW+rK/0Q3+ZMMbJktrV/Fl88P+rkKSJ
	 RtXL683gdkPSjsk1lkjsHKIJ2FTm7KoOcu5G0Ea9AXGyFFJmcqRMHpLr1gz5GtsDjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=tkxKA6dOvt1pPcrXysqUiEUhbAuKRRFHkvxFhILvGrM=;
	b=ESd4xtUiUSl44OkXE3wFW7YTIuN3dKv8XHcU7EZx4gCt3BaOk666ArVQaxQVrMLcRJTG
	 YTgYjINIshTebDgtqPNzc31BHnxG3+mSC5umYY+JThJb2Kh2Oh8iZP1CL3t+FWv2/U+eE
	 sYsXMWP0spG9OE0ECQiPvTiPC3eIUY1360TxDxWvpcO/eiVWhcBb23IBvPDUtVDBpJMz6
	 nRubgdzrqE9Z81yIRvQax2wgS0Xw0VnPSA0dV1MK6houtsLlel5PjmITAsO9SRRstNovY
	 i8jQY4zpQvkowr/jIxXgav8ms3mFBe+6+vAAPhdfyuSVBw+80u3hfcXpMRee9DcBJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhmPaKHT;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DFF606A327
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DFF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhmPaKHT
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso9019439eec.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017346; x=1796622146; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkxKA6dOvt1pPcrXysqUiEUhbAuKRRFHkvxFhILvGrM=;
        b=NhmPaKHTzhqplw+qhSwCIGSLIf4oYJ4neFD8+6xJXtc7/CcL48E6q8I142DGeC9R7O
         ep2u/MEV6Wpie6WObv9wz/e85IBbDLGYHW/AX0SWqAXPbxPaFBlQsoMl7ySPKptTA0PK
         6RmtCnjerrb9tqtpkIG5yjCKnqsqiQnJq5uQQynk0oDhSRM9kdVsVvl9YhepWe0A4rv0
         4z1KDZlMiUsYyj/sA5W32Bfi1YbaoDlg803ASJac0A87si2wHO9ssg01bgVf0HYFD+KC
         dQERAlmoP2IPEidOmJMqXVV7xZiZr/TlOBQbEOOknlCjVRZiGR+9h8SLU2d/SaQ6jwtk
         1TvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017346; x=1796622146;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tkxKA6dOvt1pPcrXysqUiEUhbAuKRRFHkvxFhILvGrM=;
        b=u4Gd1RwZiZzK/MsLpz4KZwzCB8dALuFRu8oB0+KfLK+rzAXGrfcFUdH77DXgM5dbjn
         e/rkaf/0hanx5/eY0Y9HAI06e85+yhGoHxj6Z5jzZQCrxUA6JOBbNm+4NWNpNbLXaKQv
         5phdLTk5uqm+BQ5MXzDLQIRaodp6x7yrl+3/WOsBrIp3g4myyhrD8zj/g+REkD9Mirve
         Xwbi1hKxV8+ZrPeWJG/2JxQOZQNrf4llIqUkGEQpnuupy7delR6eDHnIXRXQWKWrj0XC
         M54We/bAWkVM4NH8msLJhm7YgGzZY42kRD1GJKy8t0MvQpblH8YLnPE018D87rC6WaWU
         teTg==
X-Forwarded-Encrypted: i=1; AL+hErGUnr/XxX5QvlWFQWSpNuNsqRXBGLmfhoThACyT0gK9mjM6UKBKpYnBD845IgLOnSDpuRv8MTodlRX/Dw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KEhCIMxImWljsa73KUrhMxLKik6dIzfgd3/BQLw+qF/8U4RBm
	e0MQJWS30rIFwzXQuj4EtLBYvJoMNl7NzK0HOa3IviRO5TimicLQWhFh
X-Gm-Gg: AZFdTZehwJ2EGp8Roguavp64JSoP9cWct2cDNMqN2R/nJp2Xl8ytLfn+nMusUpHD9Zi
	dfAdpK0yXe3mwztWi+UtKLR1TIhBbxl5WHGcRkQ7yfFtyEGVf3ULz2Ef0SCUPlv/HTyPDRRfIvp
	XrcTbAKZeT466Z9JzRUTgcfKVaamS7LhQLcNd4izhluy/tbFWG/ps3aBQq6hU+ZZcyfRj4bgswv
	ZiifllIySDj9ZFWhzAfP7gpJtYk+KjykyeNhWAtxo95melEAHg+uk4AO4WWItUuDkzw+DGGzKwx
	lZkDUtAuhNTeLkJcKxmCS7LXLtvh7poWcuzJ1GZqQnmszrsTncKiOaNJCQmttpCvNbQnW7zpeDT
	AS/ecW7fOQHLmr6R/QrCup5GfnqUBjgnTlk3c28T3kLrZ4H0w0LNPtCSMl1SXOHFUrN1y0MxeoI
	PrtYhow/tartKkPBasGy27xyNVmoLTfT1FhkIspj0iWEFEAVX5HhDijdXR9lbw6RpArmqT0g21N
	IG99c7FIQfNCruw+knq14EGuhWnyxmjhHnJWvel/8KiQQ0OMrfzz7QNAxCfRyF75px3f/YPfFlF
	At52chwnN+NlU3pWXMQn9BDD9R8YZn0mNXjtimleizLsc+ZYlROwvBCZCaW8GXtvlxP+NhBhsDt
	SA3hyW5JbYsxKMQ==
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr31300867eec.9.1796017345877;
        Sun, 29 Nov 2026 21:42:25 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm63425803eec.18.2026.11.29.21.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:25 -0800 (PST)
Date: Sun, 29 Nov 2026 21:42:24 -0800
Message-ID: <0e7810d2990a7f37c931dc75ff0104ba@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Vojtech Pavlik <vojtech@ucw.cz>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/10] Input: adi - prevent off-by-one write in adi_read_packet()
In-Reply-To: <20261127201050.3532488-2-lee@kernel.org>
References: <20261127201050.3532488-1-lee@kernel.org> <20261127201050.3532488-2-lee@kernel.org>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Lee,

On Fri, Nov 27, 2026 at 08:09:55PM +0000, Lee Jones wrote:
> Compare adi[i].ret against ADI_MAX_LENGTH - 1 so the pre-incremented
> index always stays within bounds.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Closes: https://sashiko.dev/#/bug/linux-951334ec-a996-4dc4-a03b-d7e6f716e5de
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I already had a larger adi rework queued locally (including this fix),
and this patch also does more than strictly necessary by reformatting the
unrelated "else" branch, so I am going to post my series instead and CC
you on it.

Also, there are barely any systems left with gameport adapters, so having
a rogue device attached is not a practical concern and we do not need to
mark this for stable.

Thanks.

-- 
Dmitry
