Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018699;
	b=tfzDqFF9EtTJsWQxVOy79hF1Dao1LqKCGaeufot2LkQ9hCDQ/RPaJR8O30Gm1kJoT0zb
	 geU/n8qaVPNBKqMrkFxSEqB76m9JPy/pV4N8k1HVd+XuTzuxcHRuumoK7IXF/4srEfUSx
	 gKpw67HpR3x8j86ZfoML28yROIUjqcInAjenRrpcjr2ExPnDzLLAMKqEaFnfFOHTDhEMz
	 43M6MCcmtEcuRhEGCoVd3l1KkRRnrhQG1doQ7I9a7RSCvI5L6Y40zzmdlz3vIQfiIm0NP
	 Cp3dBJ0uzMTOuK5RHQrD/mdk1pOT/mSjIN7Rhts22s3ywRk7w5rTKvOFvARJLOLxDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
	b=DEAZ1+lWul2M/nue2v18GK7wq9rN+QnnaNmNTMp85X2eVjPXexIZ1+xgGti4m03TQ1Nj
	 vatvUdVzR2eJlKl6biO0lW1QLX6o7ntNNH6+OkgexsxHeoLt80usGATs2D1/+nAg9MUWI
	 BAi6964pg9Mowo3ycDs5aWcij6gxPv16eOIb27c5qWTfhJJgwu9TsGuxCj5VR+U0zpwFP
	 2Nmp7jcDfovL6cAuEli+urP/2jxPqCPjENlnkmpXZQZgSEb41Yo0+3u65XP/jXpvDoRQ8
	 n1QUguWBWc9CaTpaN0Sdv6yiASP5iJWGHVehfC0sk0IpmsEmTORo90Ro1jf/6DdwKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXCy0jvp;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E885F606A325
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 06:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E885F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXCy0jvp
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso67444515ad.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 22:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018698; x=1796623498; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
        b=CXCy0jvpUq8jG0JrGAMBSXtu+BH7nWv3tGafKL2YB541+TAJFTW4xHPNGBL4KnhdDc
         yvptB85jLgue3s6aRcPClSIPNlPqZW4R6JosJirg49GJMyseVy1yhowpSfN+fPCoFe9f
         ZZqKIT4CCV9U5ka0ZIIjYzGjIH62a0MOhNib4Y1llGaMi3/e84KdIfnIOLmjZ1mkDpJb
         9sb8uL1AWf4XN/38FFgrtAjecncw2NG/kWy5arNYnMB+I59a10YOPAdQabcj6IN7w3/k
         aoaO66k46/J2cJuQNTOJOgxiI0M6ZHi+OTiFcPSWPgk4N/cH1VWbWSjmHyL8cpYpPOpk
         a50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018698; x=1796623498;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
        b=xfeQapj4VKeuPOeqy+20olQomGXu+WDYvhYXnJU0BKXVJ7TvIHWLlTISbzqQ0apWM0
         uzFQ7Q7NIk1cy477QcFeG69VPKIwoPylo5NVtFdNpyKTeto0sSHc8s0WJkavmTkndx36
         kDiAIbeFqJGRobq2jErlflZGqdvCXygk+YlF92IRRfWRnku/D/8zs3l9VEZa6Z7/FwXO
         fYH9va0NkWl63RSMM9VF8JPVWNugEPsg5lOJ/9wY77hCDJuK7680PCOfUu8cpAdIsbvm
         fRL01RHOYSctdnYbaImhY/f3nRzfgWTaklplpP8PuHbrjGobjRC16+QqCYRvKfTUxFrC
         kDug==
X-Forwarded-Encrypted: i=1; AL+hErG4PjFG3HIwaS/8ZCnkZTxBQMivDz2ds14Fg/yK5YzgCAtGDFWX0aa+jL+KhnD/wwreA2TgB2pisJ/tpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+k+YOAjIctMHS+xYydJwbrH3CTDmE6X1ifkkYUS41bCrL7/RT
	CUs9gdq0nov+F3yKAElARd301iH+o6gloCLATZsix2GICdT056j/Zexq
X-Gm-Gg: AZFdTZcAnDmoi1EDR7Ez7iII3UK6mgolyKAIcIlyi79DPozVsk+RTTINUzdj9vCyjIG
	kGfRmjMmY/oNPIX4zp6mRmmeFAEvYSCU2dK/nJ+To/3ZkG4c5fEOgwaYtgu0CQBni7nEaZvuyVp
	FkTWR4tseeGr8H7K72fOA3oc8IHt+EorUnPXjkECxneF76RDXqMvwXRtKkAqu7a41AXOd7suIFU
	gDBxvvTl+Y3niTjv4/U/5hgs0Kej1BjlmssQjI8v9ti5j9aVlCUkf/bDNrd9YBH3bpxpr7yTgOq
	UgRmTZJnHsennbXZP8DXbtSS9cy7pMbdP8cYm3TXaXcyHpDz+e9thAcm0tgeWQqOG5gj0yF+ue9
	tW89QHBY05YBWWTnGrLvkCikLiQQj0yt6/PHXAs0dX6aKrKHYqXcvYyHlCLUNNJyjs6IEpe7spq
	aZ6OtX4EPRUmBq63oKAtN1V8lX3X70w93gjXBLt7gNhPnQ+cotv/9wVgvBPqNSD2lfPbL4aEkUd
	UzERrGVKfOhuDY9KZcDN8imQQmi0w2O0+gB6t3dQqtDpvALtjXCxpGg9zuoE3P+DNlp6Kzw0+kj
	Bx1BoRvQoFs8glbw2ogP0fzKmwiqHf93UYtIAebdP7IXWiMYZ2UyJG6UG/LwS87HzWyYeGU=
X-Received: by 2002:a17:902:f54c:b0:2e3:643:279b with SMTP id d9443c01a7336-2f03f1ed636mr238578685ad.31.1796018697845;
        Sun, 29 Nov 2026 22:04:57 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm160901225ad.50.2026.11.29.22.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:04:57 -0800 (PST)
Date: Sun, 29 Nov 2026 22:04:54 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Anthony Liguori <aliguori@us.ibm.com>, 
	Markus Armbruster <armbru@redhat.com>, Juergen Gross <jgross@suse.com>, 
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] Input: xen-kbdfront - check info->ptr and
 info->kbd before dereferencing
Message-ID: <aw0SApwGUaSJ9Jod@google.com>
References: <20261127201050.3532488-1-lee@kernel.org>
 <20261127201050.3532488-7-lee@kernel.org>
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
In-Reply-To: <20261127201050.3532488-7-lee@kernel.org>

On Fri, Nov 27, 2026 at 08:10:00PM +0000, Lee Jones wrote:
> When XenStore disables either the pointer or keyboard device,
> xenkbd_probe() leaves info->ptr or info->kbd as NULL.
> xenkbd_handle_key_event() dereferences info->ptr->keybit and
> info->kbd->keybit before checking whether those pointers are valid,
> causing a NULL pointer dereference in interrupt context on key events.
> 
> Check info->ptr and info->kbd before testing their keybit masks and
> remove the unreachable NULL check below.
> 
> Fixes: 3ef8a2eeb6dc ("Input: xen-kbdfront - allow better run-time configuration")
> Closes: https://sashiko.dev/#/bug/linux-9e0f9c2c-45ab-4045-80b4-47629154e917
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
