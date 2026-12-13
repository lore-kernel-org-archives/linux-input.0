Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143174;
	b=GKOSopatIzfu3ZA5lhwKypB5G8RFI7T2uCsK0d2imfJk/dc6yZYlU/BjnMgMLZAz+/hu
	 VhCbXLS9qRKQIfk6XMx4Y+MdM4bbr7u1QTZiUeR4iOR5IBfyYbdO3/Jz+VdsGykcB7jF9
	 S+ehifZh/olXcAG1rrORrHbeK7HTsUbNDtJ4fN9gbsCUPQbRigqHtjWW2Bq4A/v4FACvq
	 mgjnHfj6TUXs5EIcW6Nghf8DqFyo1ZRP3DEEDnV9zyZgg390OvmA8BFUnPQuBDgkXzrnh
	 3+5idLuvNLq/JHpKMWMTz11FWop+YSbznQ76Vgp8hlElk0DOdTjO2vj+GuKnq7lYxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ycsqFJ3W0+6YLfIPgshebH9Ew4Jy3TZKkzJ3+n1sdQQ=;
	b=4AyVVZQ6wFeCsjdS424TniODFFtldj2T6A7o/KlSOEw6R4X4JwtUW3yBVxupDAYOdM3l
	 2Snl9XAA2JwgvbXCc9hNy7fp9/xu1yFyvfBNcG6/vmDs18JhxlUoVxXn7ji1UVOTWlwth
	 4+TeK05KpnH3T0YF/taSwK4ZyyhgHyL4vtUwgDUenYpRUj6qBj0+N81XiN9IHyIbua2de
	 3MKN9nukwB4yJ6zuYAZ2XTHyZ6bOfb9A7FdxTdn85UoU3ZjbFc5xLfF+tW5iuCF8WJ+Jn
	 VdaZ3uouJYdABdmtfctTM3AcKdPU3ZtdljIzQQNB6h1sd9p/nDkdZzQJVpqS7nxD1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2dsBhCE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29761606A329
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29761606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2dsBhCE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so4880623eec.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143173; x=1797747973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycsqFJ3W0+6YLfIPgshebH9Ew4Jy3TZKkzJ3+n1sdQQ=;
        b=F2dsBhCErjhWLY3DDl9FLdfO5JGGx+0Nn59mr67+AKVcyD2dlCtE/KREx1BZ2BTZ/o
         3fOcOytnbwLGxL61TM8BXtfiz8gosE9/r1n6kaitXXFPcGNQG2NO+JBKop3xi4QkWtdw
         cYfdsXEI1wcbdvNXEy7mek62AAr931v1/i0m4vgDxW3dcXdflApAZBvX9JEjqNMBvkze
         n9qLUgUgx+s44VWmxO59pBqikLLocm+6QRgm2cdRQpjyKuFzO3T/oLKKuRUZSGgsw2c1
         OttcdWgzWsTgTzt8mSDJPGLUtllmi/VCd4GkSaGP3aUDcaLVmvRlMgjtu9K55238qNNa
         9SCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143173; x=1797747973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycsqFJ3W0+6YLfIPgshebH9Ew4Jy3TZKkzJ3+n1sdQQ=;
        b=IBUI0DC0mDEEGYhB8gsGmUIKIPBZ9aCsJfvaGwXsOO2jP+HyVoM1DnwViVFc9foJl4
         IxqvDza73g/oJg82BcWBkINvh+qcO4dluumtkoe0NngWOGmGhHLmH5s9dch5oYEYG3FP
         JlQRR+sAcBkF74P18WtMhIBYSdjgoTiydI/3XsoLdXiN7is/F6ucaKqph5Z+Yws/dYci
         O97TGyY+CYvv3OvQ11TiCBT8crBIw304P6vRksns9xsblutYrjQN/oo7ISJD5wRN5rEo
         lyPm3FeB1A/EmywhJ4NFNJJmrOzbGfpy1h+v38whyVIELZUMcgpXqokTjrreu4a1Efcw
         xPYg==
X-Gm-Message-State: AB4q+uFjRCoqLHEZ5n7Gld/mIjpbg1/M0ZP66elPe1uqF1XO5jV5qro5
	XtCJCzRshJHBPuDpKSVv7VCLW1LE4HNrTGQbuXn+vtuEnPd91XVzEOIaBKrzxg==
X-Gm-Gg: AZFdTZc88HeteXwlRW1CEsqZL9tPIxRSjKyeWFke+byxx/jGS/U9T3CqEWLIR8WLmGU
	cKVwcLU52MQMQHZja0GsPfrVLL1ovhFD8mTWq3xSQn+byY7xfhh0SKZ5il0prp4S5Pirm2o9EvD
	dDob8SuOLz2UCyympUJItHC+pPrqS2pjjA6oZrMxVSijCMW4ivlBE+kwdfq+3lf1W0VHteRThQl
	tf+7SWHM0Ab2YToxokzxUqo5mAc9PWqqiJkSKMBN8v7FmAKSjnEbdvCJhJ+F3vdcXSHDt6MJhja
	SW1UrFWYOnT248Z5wwnaLawVEB0WObrvZwbvEbPjQ4FvNwjUNvnANOesp0ec4Pmy5fvyeYIegUe
	4sY6QrkM5cTMzsu/n3bwPkuL0l86EkOQ4nqSYAETOtt0xW87/MjAtIHjA8o6S1yqM0KAtfb7pIy
	ZgWj2dUj2OSITItgfKeADpoFOoh8/Q93AtR3X7IwWh0G77QTVffViJf6CBpjqb+nLm0fNmsvJQi
	I3RNMjyaDgXZ5r40050DKzpsWWFLZ/RWfPl4JhmtHQjimUNL9TkqUqYZRxgxGQasX6dYlcpZEkL
	4lAT24Wo8gVvQnw1GfB9B5mdeEUa3AcUEcy+kZvlPBDe5Tq3A2uWJOT0/bLXPk993mI77MI=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr3483151eec.27.1797143173149;
        Sat, 12 Dec 2026 22:26:13 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm27295997eec.18.2026.12.12.22.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:26:12 -0800 (PST)
Date: Sat, 12 Dec 2026 22:26:10 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Andy Taylor <a.taylor.4086@gmail.com>
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)
Message-ID: <ax46e4-7n0xhyx6q@google.com>
References: <20261212000636.4321-1-a.taylor.4086@gmail.com>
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
In-Reply-To: <20261212000636.4321-1-a.taylor.4086@gmail.com>

On Sat, Dec 12, 2026 at 12:06:36AM +0000, Andy Taylor wrote:
> Without doing this the keyboard on the Slim 3 14IWC11 (83RQ) is
> completely non-functional. The hardware is the same as the 15IWC11 that
> was already in this file.
> 
> Also first patch, so I hope I've done everything correctly.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Andy Taylor <a.taylor.4086@gmail.com>

Applied, thank you.

-- 
Dmitry
