Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163019;
	b=WMwbVOiqBHJXtDuhI1H4EtUfMrLBx7zPSNFfHfRl5OtFfOnh8lOGXTnZKWs2NrrjFbGd
	 BH3IhW1h7d3t9pQ9naNC4dEcIrPiaLwwe7rKjExaTUDW0mKiQOiKN/fm+VyH7AasIIf4T
	 KC39RFpwGvqYV7Ffpcg5IAE7F9AytnZOh2X5uj/ZCp5uh8AIWMX60mD5MgprDP5XOA+zF
	 rMvb9eeRRpK3WTCeyGHg06gylM6JIMtn+abJbepNGfpj9sMBo6yu4hiEPbkI9u63JtcWo
	 GvoQBh8ZT5wlu+PK+fTrggGCBEbYZMITaYy4IN5vfv8dEB6zXVVvSgjUCuix6/aLU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
	b=rbNLAtZDLAcjiNhJmb7ZFz7Desq9FrUrZeQUY8fmj99bglssSP14OwuKCjNgvJNI1RPu
	 y83LrfkTK1Oi/ScwX5vnJG5w6xnwoWm+SHPqfzkPQaxGNoLYwJaDhRdRvuJvwXJJv9UN2
	 3eBzORxdjWGmdbIMoGyo1BSKgGH0mEjRe8+Aa7wd7UbqtwoZxo2TQxM3IhMJ/xUTVgd7Z
	 KrCQ44RKQ+JN00Nez7Nd9aKh5LkCSxqxW/zNZGKhddvKUAdCSYV85V2GNDMpDzRLsfaXc
	 bbG60uq4eFgRZSs3FyCAt6N0BG6em0zzyuBKLKLI7xmMciEg9aicvS8Z8rJjmtzi0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223F1606A322
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 22:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6650484c88.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 14:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163018; x=1796767818; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=Ex1BEtKkE5AOdCQlQYdSXXyAH4u/pxWQE3aWn2Fpl/FDJzrJkziUK1iW4J5mTG9xWM
         X7buiY+0pXQbrAKZ8kOs5RmubbKyGY13GE0aZyLGi3Yiz5qnnr4WyMYjRWqOj/Grbtyz
         AdId9R5SXSP+4BKYk6LQ+OyJ8f3+YVvXkyd26tTTAzvep4JvngE2cQ5Km14wjUAtXYsq
         MVeKw6StMcdCwid+3TGwpY3jwoKr0GK0PnaQt3apbtO53zQMMVus5T5TsXjEn5h4x+Rh
         OaIyar4BAoAcvVXtyQPccPr2YrusPXiigqDUb9CdTrkdr4sRbqsvSUbUDIfRR2qdZW4f
         qPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163018; x=1796767818;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=J8QJ1K/plvnqK+aSd4I85RcJ+qZB/wFDBZFNjhgIf/oZPuy6hKIingtc+vXr4Sf4V4
         H1GBc/OEBpXEc+V+BLTzf9DpYaKyftkUOrywvg92rsOQUpngxXOzKXvDuONlisUOFLVJ
         i5xqeN65EN7+tPOAiV7tcHdOMjpqPPUx3/hpgMmRrlvAApsG92ID+k2IFlJ3b0NQKv1n
         kV98uL1nczSuN04D8WYFhFZSZhHhB9aid6bangTfGXdmwjqYW7e0vXy0Nf11dBFghNl2
         iJqL57mioA18WgCVBIZAXXWeaRzOkgdj7WUvugDjP6sHDqgSWEyv9TsRAal9iwXjR24C
         /2nw==
X-Gm-Message-State: APuU4Z/hRxwvVzM/Pn88zmbidNjCdwwZfgD1Oh0aWpKfwX3hLEAdKJyJ
	NMtFujm1Gt1t1pOTGzS69ZW1KB4+Zr7DH6Y/x//pleAdce/P4P+ZmhF9
X-Gm-Gg: AZFdTZciP3e5/e1Ir647tKQYcnwpGNDBHFJr1i3aeZaP1UeiIOBjlEG2j3HBTYCW8bE
	ycPwMO34qJXw/JJbCcLjHlKhGsMxyRRPNbOsrrbHGxtBoDilaiUZRkjT1WTqN/l+W4iIVW3lO+9
	mbNJ1uDptoWKHHutJ+XtsVVbGwqAkx6Ic3qW5J1a5J+CvIyNw2h8Tydl2U6DjwjRUJbntFDxiTU
	Bj3TS9rL48wdiJJQ8AoK2zLiVo9CvnDvIgZd6//bY/YOIe/14iDjteNkcD2RNghsYmVVPjBLDYM
	8e47lMmRGtwzSxy96g47oFWE0Ug2HBCnMAfunLCkEnNKSp1uhk2tStobZqyxDSwMuCwDLmuYeTo
	fBB4O+K/KH12gEaRcoOpgotii/5CRPit8Lp2IBh3TO0RZSfQSn7WgyFL9DhOsnvhuYej6O9bUAO
	6F5qUFV82MgEMUkaYJB1YasqbpnhoGjJ53tlD212J/dgz81Hma5mxAMfMJESOj3GR5zKxTg0CR3
	ORK4TZEZpQxqhY9zdOe2OO/mpHvMCgypK+NAkCMYKHC09SQ7t+tN4mWSJ7mIhFuBrZweiIuvfdF
	54bEg2I57b+IqIit3T8hTN3zU+VBhi0thhMO/IPrVQFoQ+Q+pBGc99CyR+CqR2N3sn23
X-Received: by 2002:a05:7300:a986:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-386c6e458eamr30965261eec.3.1796163017858;
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm48425085eec.4.2026.12.01.14.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Date: Tue, 01 Dec 2026 14:10:16 -0800
Message-ID: <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: linux-input@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
References: <20261201164021.1170152-1-linux-dev@morknet.de>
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

Hi Steffen,

On Tue, Dec 01, 2026 at 05:40:21PM +0100, Steffen A. Mork wrote:
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().
>
> This patch corrects the transmission of these scancodes by ensuring that
> the proper Linux key codes are passed to input_report_key() instead.
> Consequently, the remapping for the console is no longer necessary.
>
> The Atari keyboard driver atakbd.c served as a reference for implementing
> this fix.
>
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3000
> Fixes: 5fa28ea42f28 ("[PATCH] m68k: restore amikbd compatibility with 2.4")
> Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>

Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
console keymaps working, and Roman Zippel pushed back against switching
to standard Linux keycodes when this came up again in 2007:

https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com

It has been the driver's behavior for 20 years now and changing it will
break setups still using existing Amiga keymaps. Unless Geert wants this
change, we should leave the driver alone.

Thanks.

-- 
Dmitry
