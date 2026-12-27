Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351157;
	b=NZ+DFnHu4N0wLpf5oAwxmBGgzMX9LnrXr7/pbes+eO1mJZ9CgU2RvWI+DokJ3PX220d4
	 UgblUfmOlcSxxNlBkewhb5dJcCskMTf9u4T1UnpVvJTtLfnho0aieRnRArWxcouUWchkd
	 OqxQkWlwOsk3bAVGCkrZP3EmylD6hR5zr70yKGufTY2D/MxdqC5PK8JjtbLb/azwGTfq+
	 6Ecn4fompSpXWEJvXxj1xFz5LdtRIcb+Evni/NX8RWrc9UOOfORaq8sNA1CBEngYpxg93
	 x5T8jljzwzsNO4/voE/Kynwg8QINvOYNsSw/DGmaK3CNTQCr2dYa6NZqWi7vk2yBn7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=GwPY59PdlOMhFgou3T3o15d6Zkj8PszjfhFeqSek7pw=;
	b=0nwg1VyCHMsLiCatpBqA3uPCIPz+0/9953gllwuSdCbpcoxw9uYdg3nYTbENz5i8fHuP
	 4npSdCZf1709JYP2s7I22FKblQOJ5jAwoDhjve+7WBJKr3eptwB2cWvi7YOhzJ+IvNwq9
	 ZUlly5lRZBOFvM8IHj2AOHBsdJ3GsALnll4i1BEdvSAtXWNcOPj+HI9cZvWekNXVZCmaV
	 Gs/1maarZkPu5O5q7zXTZYvORtA68ejbs8ITWe2S+OPQzWPdOuOW3K5313fvnG2m66nRn
	 ttNLHUBJZlomq5pDbwm9uMmURypi1GjKPzRSwZ8ByVpplSg6ZAnOTKpIw655Lca2Ong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUUTLTP3;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5288A606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5288A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUUTLTP3
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5801003c88.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351156; x=1798955956; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwPY59PdlOMhFgou3T3o15d6Zkj8PszjfhFeqSek7pw=;
        b=GUUTLTP35FYsBJ87o1CAfbVsoTCc7skXhkz+LQgGaCx0Y6usG8QjXymxfuYWi+Ubxp
         tE9lO/hEYJsRWh7P34LL68e2P99yjmHhJ3dqpWrDZR2LOAmuotM0n+daCOHH1yoir93H
         U7/d8oG0xKirw6G1rkZUQh8wR8teFfipHG5Hct0SfLBHRgWOwEZa2jWrB3vaTNJlvPC2
         nd7JtiWECYrlNhYwByXTdtKVEy3sNLR7NECUACYIuNo5XnLGCeiMPxg9hahCuzHbPYnL
         7y9A0YKWHHUeEGbX51VG4pPn8OuCYPOaY3/1DP458D2tW7ZWjbM238YLpd0nIs8XD2nP
         razw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351156; x=1798955956;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwPY59PdlOMhFgou3T3o15d6Zkj8PszjfhFeqSek7pw=;
        b=eXSw0verHlr+IedA0wvZx4lIBHf6U0ReB8H0XFAvgeeD8stLJVtlTVQsWFz/dIYCaR
         Nmf88XD9D6LCLTBiM9IVZwNg/Xl43WofFeOeXz9hofI8LZ1riPEXs7DDAm7ap7vHSYsH
         yhAIAYdgPfi6PLY2XVMX9qRKh9MaNGlu+7HHL9L1794ZOAPQ/XHzdFIaEqK1/u4zMBsS
         tLeDgcpVIj8IoOTXoLyo8OpIGsC17H0yZOFUx2z4gwQsO6dcw8e6byahCy753jnOm+Rs
         38PA+xA5i1x+qKOsLDohh2om+WFIor030l6o8t6bN71W21ZZa9yVnUB+9TUAbbZhQaNo
         Es0w==
X-Gm-Message-State: AB4q+uHz2EC75dCzxwrwMVoAwTFnJbW+9P4nVV1FIkzw08bSoUSJ2N7k
	iUJeq2XfqnG5rqncPgd5FOWs7G5M6F2ToxHXa+GO7qnX0wVvNJLaPYu7
X-Gm-Gg: AZFdTZfvpyEwWxOyIc+CtuIxSQzRxj0mCcqZl4FPiBBgp4Zqhs8bJeN17M3n3O4AcBW
	S62WdUoNc52ZyCLLzRjZlZCWvE4qztaA+OdgAOLLCKUGc46XWXwd3rPiYZFFw/Yb/0bcGF+gx4G
	ffeh+baCGErWe3/lxhe1VT1Zc1UPLGef2UsRmxM4E2UHquv1cs6Z2LcBEBxjegY2jRqr0fqLib5
	ZSkP/NtQXuWhnG+NdvParXarJtmMH5Id6hsFjJykizAVJT4TB7lydnAYKjA68njkyU8P4GCccTZ
	+fGdkgT44i7Rt782O0Ne+cVfhZ3xlfUzy8G1E4NN2UmFRRKywLapTSO2G+/GshEcysaA+XXLApX
	AiR1eKE13ecV7/vOrE9x5jTshRpTiApDVnlm1inaaGSTO7efiN4f3ZzgyG+mzfSkGKHUCaL+xoZ
	voIBfSWs3zEY32UwmBpt9mqacQzz64ZjX8oH3puWinFBQWH6yipu31dQAfrz9NwzrZrKh7qRMp4
	xyQ80Yi17n5DdHljItj/xc2m7wLwvFaDtphSS1mVOT9em9qrkrpqqnVfrivdPFr4OUcJV/fvz2h
	T3OXzX0JijI9X6Vs1XVVcNT7ka4GU2gQpjnvjvhmQgALIjLQXkVkfYX23GtipgBHDUB0gzg1fGl
	tVPJ94atrE6iwhDL319JY0fCrU8ZnBXgmh7at
X-Received: by 2002:a05:7022:b162:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1c9ba353ef4mr13885611c88.29.1798351156276;
        Sat, 26 Dec 2026 21:59:16 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm61886185c88.4.2026.12.26.21.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:59:15 -0800 (PST)
Date: Sat, 26 Dec 2026 21:59:14 -0800
Message-ID: <87a5f78eeef0915553f968dbcdefcabe@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Dongxu Su <hj117@sz-huijia.com>
Cc: linux-input@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v3] Input: xpad - add Voyetra Turtle Beach PC Rematch Gamepad
In-Reply-To: <178573965180.24908.11825133918986345820@sz-huijia.com>
References: <178573965180.24908.11825133918986345820@sz-huijia.com>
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

On Mon, Aug 03, 2026 at 02:47:31PM +0800, Dongxu Su wrote:
>
> Add support for the Voyetra Turtle Beach PC Rematch Gamepad,
> a triple-mode (wired, 2.4G wireless, Bluetooth) PC game controller.
>
> The VID 0x10F5 is already in the XPAD_XBOXONE_VENDOR whitelist
> (covering the GIP mode PIDs 0x6015 and 0x6016), but XInput support
> was missing.
>
> Add XPAD_XBOX360_VENDOR(0x10F5) to xpad_table to enable XInput mode
> (both wired and wireless), and add xpad_device entries for all four
> PIDs to give them human-readable names:
>   - 0x6013: XInput wired (XTYPE_XBOX360)
>   - 0x6014: XInput wireless 2.4G (XTYPE_XBOX360)
>   - 0x6015: GIP wired (XTYPE_XBOXONE)
>   - 0x6016: GIP wireless 2.4G (XTYPE_XBOXONE)
>
> The 2.4G wireless dongle operates as a transparent bridge presenting
> itself as a standard wired XInput device (Protocol 1), not using the
> proprietary Microsoft multi-controller receiver format, so
> XTYPE_XBOX360 is used instead of XTYPE_XBOX360W.
>
> Signed-off-by: Dongxu Su <hj117@sz-huijia.com>

Applied, thank you.

-- 
Dmitry
