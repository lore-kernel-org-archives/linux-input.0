Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163060;
	b=XCbeBG3In7g2Wr84/Mp3gJak1t8WOLPAqbPXGZQ3DUTn+OqRKMYu0cfUFweGXKNLmcb4
	 ZKDQiGNPAkYj+SGbTAt2RtBeOr7W9thecQudDerABxF+we90vgRdhRlCHEDWK6PSD8Sii
	 8njIN5lGzlyDaj4wsPjuAYvi/3MW/is3O5HnnJxvGg+rlRnQ2C9tcfgXJSH1pPWwnYant
	 rBlOd0wugLUqDBrzl/M3U8spCwAecEiKw/qnKgBz+6mMVgzEJXtdjAuLIMpagMKG5CgsJ
	 3PWnJkGT8KqYIlCglBkkESpi92K4hVNFZRA3D5zmO/tb7NoCxz9aQI7rfjzxWOkys+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
	b=WKX1YOaYB8SP5a9myYjdw8NQ5U/+Sr+YcmAwWBXuQYHD5ssXizw/VjsED272z0qgNAxh
	 x9Q1UT5A1ef0h8qaVHniGQumK2UMgfCOb1sG5oTZDLSMamNVum1hnogjRkGinY7je0l9z
	 YG6fEql9ki1LR1udQhIZMIT34I5qUIg0fnKNuF7eGvKYwNUYUyQ19ySOB7cz5RRWB6qDO
	 igdTRyEEwbOA9YuRCqDpM0mTpEWjycViGQNoxKcYlCj9s7xrxFy+ol/oW6p7iq9ejs4wK
	 d2Uk2QtH+HyDJ8KKeXa41GRyfk1o1TTN0Gy8mxbcVJkJ6jdrwiQTs43NKh/Dqey3bsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A83606A323
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 22:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A83606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so18929956c88.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 14:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163058; cv=none;
        d=google.com; s=arc-20260327;
        b=rUHmZQPrXxHhzMYKEqidERXHVwNyiVzBYTdcWNivsUi/TJcnWM8DGwxThjcE2nEKUC
         l2NgCexc9QldFZUW5WnjsW3rU/3zdLWPGdsrcMglGlIRGNmyEk5HuHK8VtFvbOo4OOaY
         hAr96Dgl2qKlyztTluV1/BcrHaCHCvbTc/YXRJXMPMTk82iRenUuatj59yhpusr4+ZTL
         qEUIFFJ059dP8bSYm8G1Un2Kbta6dyMoVa8Iku7ioIjo3DIyex6elezWuquGJUxTh3Cz
         6e7EcOVr5yWr1EVIEvReIRKdw/Y4VwpWqGl0zo4szd11+HMU+WRN2xaMvQKX4HQSEw9P
         LS9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        fh=U0zRtqr+3sfYS0TgJ6ayaPdObHbcVuh/n+aa4ihj1yI=;
        b=A9AGHlHYCgOX0xc/ToPlT/X/1f5oTS6eTbHcF3kW2g7LV6Pj8Z7Hbow+1gnNjFOUBb
         D2r69ojHxIMqRH7EbVeWJbBOc6tj7WJ+EVVChu9xdfkACHLtfGht+M/Sglyt55r0dVML
         64WANDJY5vRM3lJ4NaRRtSzswB5z0OFzYatKozx5bXspEgGHsgDCcu4dI2uOkeSZQS8T
         ADSN8+mSpplKnw6DotHDrMQ0oLeKYS6QFRjxCL3FU4FjLLfAAllQuaeu9ANd+sSXgpxM
         hnMHHBRcJ+z54SRtAczfv4eDnadwH3bGaxLTUN9waEnogn1NWq16Jgl9CTT/dMW6shO2
         qJ6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796163058; x=1796767858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=Wn7equpUW6JWNpjUZlhsqiijLVg5JI7enKImMTBbUlKSlTu5+ZNo8gA9t0yZ188vVp
         MERtP9Nlw9Qox37P035zfqYWQKjm9YHhPpcXFKQok9LZIwdbkTZDiZ99SFqHORGQQ0wU
         b4EDhD3KHIvTQ3dLAXuf09hxMkLoFAoLXmhXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163058; x=1796767858;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=cWkZ9TNN0cSgOJzff0Aruu2nuV+8wO6YQtdagYu+qORdDFM9OVl92VjApF/rcwX7bL
         ZT8tUPP50JpWLV9Lo0gn3ZQAii46cpVQIDyihBEJjQrs5rdE65CFyFHRTMq/ESKdVvwC
         h94gK3E0PCyhlIHZ91P5i4V8kGWvsZL32pclsnIfSX9HYxB0poAJZ3Dl0r1+JCFKGeB4
         zZwN8McpFrzkKygezgTJtKTT+EiPyh+n46aRlW6L03yIxLZiAap3N4TFD2iwPu2S5AbU
         C1d7uymy/3Q+n5Bz9pQskEhVMNpRqBWMgltH8HX37ymNUxmreA0A/Xz6NY/wy2IfBdtd
         R0Iw==
X-Forwarded-Encrypted: i=1; AL+hErGvSudOvNl8fOwuqfLT+YfIro5H4VV+SkgDMACV7pdRM1zvZSSWqMvI7RXSayeNI7E98R7OBR4ebkYOLw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oOoJxRciOPKW6w2hmJi0sEhsfjhx7roJJc9AXY4+oP0eXhnbP
	ybTlEpmVLaVwPbjV/xzFx1hGGOLWsFGEYD5mvYn/T+nNxA6Egqvjx6RXDQheawlapIoEysnSMGV
	iBygMatdv7iPFzPTGZSUcPUPuq7dlgdaIHq7ftviA1w==
X-Gm-Gg: AZFdTZdhOyI29fJu34NBKy6IQvy4Xc9rj5jSK3lIkh2/FPScXdQ/j6zymtNmyMQ4ecI
	3lAATRFe6/cRmvMp7xr4SoRneAxM2cNW9AIQobcnyG/Pt+CQF7spWI/Q/dg4GGCAxakyQxgdIZS
	6sTtTyzAL+LvId2x9fq4UoI43rpN6r6hCWQ0Nw8M4abIcM1sdjjbIH/Y5OqnlMoGIO81FZ36FS9
	/3LleSX9NUw+G5ZGj/7+sUk7ugzbU0Z5DG9pr9uc+Cq95hSK8qV0gAEtJd0DcGLbY3/eExC7vAO
	ryDjpQ4GmMsZMWii9eT1dyVqhA60pPV8aM16DiQzIGkoFhKJ5rLsZYrP6c1BFPmLIyZhn4mp8uA
	sK2s7nuNPCpfgEVsf/srs+tLvvDZL95WWYKkwqKM/
X-Received: by 2002:a05:7022:ea8d:b0:1ae:59d6:91d7 with SMTP id
 a92af1059eb24-1b5568eebafmr33825097c88.40.1796163058024; Tue, 01 Dec 2026
 14:10:58 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 2 Dec 2026 07:10:46 +0900
X-Gm-Features: Aa3M54r9puh2RZnGbrk9pWr_UYeybop54jPV4RC1s0r9MZcToC01ooS1eCp-fOg
Message-ID: <CAFr9PXkFaigV91hEAigLa+pgVV_52SyvxHPLCFM=DLY-Ht4r+Q@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 01:40, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().

I had he same-ish patch in my tree. For me the keyboard mostly worked
but pressing ESC sent F10 or something instead which made it
impossible to get into the menu for Quake and play the game :).
I pulled your patch and tested Quake still works so:

Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000
