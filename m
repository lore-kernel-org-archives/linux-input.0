Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019472;
	b=NpsZ49w1mMmJaolZ2qm7ETbG+KSzuhMlTCSAf7W4dvGdKi8tMbNkT/BsGz1nKCgDoKco
	 3YUs4kV+GwW6c3erKAtY0BUjTAKVXQHo2TTwPrikYekFkDR5hTIEIKny9dK703yE4OTLl
	 tC7lQAjfqArIOLTIt5n4fPvGVLRQkPKXMNLa/aIJqk4P6o09GH0UlaCoBkuiNmGKuqa3S
	 2yxcBIthlcOdqDhSH+ANhPv/E82U4TwLFIEtj6EjwHs+AKgJtkzg2gzA9xcLuhB9B64eC
	 u4DDMF5Cy1Z+dIBviOTdygo46MXPSm2qrDlCCSDqX8LB0U1RlVZYaah/8586f5i9woA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
	b=PPOuI6cvno6Wc/rddOAQyNj7JYj0HyOHLq19Xgn6y8RL0OSl5ADsr/oSk6XMVgVpRJFh
	 IzZEVcztGimiiFSJLAnyG5JqYeqCay8TUDvPweGOxFnuRTBqj0uU94vg+96eySqSKWubS
	 X3sCuGOVqUzyez9rvO7sqH+UNKGXd4vYjlC0u8NM/lke+Mgbz3J2xBBn83yrvuR6MUcOn
	 0t2f0S1h3jafxLkgzM0Is0YhGuVhlQH6WHTbhgNA2mtPg9sQ2sXB/ujdIaFyU+YKRC8qn
	 BvxJIqNkUPxVh3Wh9bPba4j3CqsczvO5T0iPMH4FxPxRiXXlV2nwrXkfntO1z4ndmSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmKXMsZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A60606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 20:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmKXMsZH
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db0791748so1282886d50.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 12:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019471; cv=none;
        d=google.com; s=arc-20260327;
        b=hrhevEU3jt5fso26CR3vAavLDV481OlyOT2qLLOfF8UhDTt/Nz3/TP3nxYtIKL6TD+
         VG5SGeJQREiVfbQKoQKY+vtC0VtWOQ05m+efglASBZYpEV2fJsPqEP9GSPxt7IOjzvpf
         +l7waqN/99YldG7/M+wvj7YXY38aeSdzhSsZ0b5rBvnQb0il0bUyIU9HUzfc11TSBEXo
         ByNfzq1GRI/rlEvESz1AzhAyKW+vaDuzLczx8Cn3E+mk9FoapvCjh/x01Zb7XOk3IBHF
         FQjOnoijTuTzVAlcuW9TQZDu25Js1JO0J5U9Biwvd4vUlmUEyBguPByLLRXQZSF8WmrL
         yrVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        fh=wR165WLl/0HF0KTFjhdtp7S36+o5jIiM0DxfcIpcfZU=;
        b=XXImLQGJyjJNdJi2JXW//RLAnT2wvaAWRxxSZEuHj1857ohZ2wtGa8Vg19GsI0kzag
         5r8d5OvkAl0nYGSK95zVXo5rSiXWNy8sOH42uLVniR2fATQDKMDmVHYlbCxVVkizNVec
         +xfy7cJoUlND1Z4vVwknQ38P54azvDYLdG+Rr3FxOzRnwUe1z/iQPkF+qVEoRtm1OTVo
         6R0APDlSyrdUGohKOjvJyA5pi3ghB7SWwvDbbHnt2OL/uCIn3TLNabJZrWwTTnKEfU54
         APf4tNAnUYPNH7tWcZNVzB5W27GjAnB3zCZkMqL2+MHzXluogtugQI+5ZqE56gRy9pP7
         pGIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019471; x=1797624271; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        b=fmKXMsZHzXFJgq/1D4k+uBV774iRQWcbRVc+HyjbqHmZyu8I1KWZ4Q1/8fSzZQo7Dr
         Id8n41sUWI/StNc+rXq1LJ/2+7xO4Sqzt2Kq6aHJRUoIwgRQ4Xv0wIc2jk+3kOfrulIm
         gQ70902nDmvXM06950YihosHd3+uSxgQWfUbs2ekItlZBSBqno2Q802djP8FKtoXdilH
         K0rBPLQKu9m10PWW1sX3wlMWPhIOejpMzxBL0aBpPbovqRPbuzdQZFOfMPa0HAII4u4V
         iKOgAmzUU+OEgam18UjRTnerSCVVMqfUkKd+15ttOg5chFwe/bv0Jr2vOWu0lmr0Wpdj
         xfkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019471; x=1797624271;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        b=HnOz2rqDVzObp6yIelk0C7GRrhC7/t8dLMvKZHNERZ5+jkiUZ6Hvipfarmp9FonuPs
         S6uJ6kLQg55nbDE2vAaEX7R7H6VMnDoCrytH2RwYW/tsS6zpg5JCZwvOOF4GsYN9El1n
         TN7SxmwvFLMP3D4FaSdYJhUeiivmO6XcLTeXuPHmu2dSTvSz7tOvn6UTGUvmxAoflD9c
         5yAgAwMhQbrmj5/1QbzkjeLQoCM9bbIK2FpJ/GYXh3r6uXPfWjLVXavqMJz5LmkvlH8g
         Z+SbLohAK9TkjaodMAAMRQlUrtKJIInQj2+PdzhPaRli1WdRBpgnvsw8OpvM02ullkEq
         109A==
X-Forwarded-Encrypted: i=1; AL+hErHXaB+2dxv5P4FeXkn+zd0ZUuWT/w2XZq6Ff6mV2L7lXU83faSKG1XVhdYAvSxeibpywth/zqt16xI/IQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Mbr/c1IoJ99jpvW88pWNc8xQV8aAYVu4+wcMvveD2PneE630
	0LLfkp2KKtzUOE5HK+ou3K3dzAfxfWAzKtVpBcJ/AyvYYufyJKHQzFRd9NnWPNkroia7Ow15pZN
	qAONoBBaMlf6WodGdCmvhv2iObXvPWTQ=
X-Gm-Gg: AZFdTZdJ+khMTMZhmQ+uN9kcPJYacZjOLQxtGBNUifM8+Y2dusQlPOw9IQlbHRzF07X
	vA3d+eSGcZnUZ6G2taNV4iVJr7BuN3oXrIVHV+zWQvW+tRv6tVbO5B/R7J+ChKAwb6x1rA9BFc6
	IA2k/VqUjCeFgwLRLTqEL0hdGChDhgtHIAmDriSiBo4V4nF3sIrbevuXStDXtb6Y5NNt727mrOg
	JIkeESJAqNChrDwjUgHmFOzQr42IFP30yg/YZmEDTD5svTJBzOlTKxtK+Em2BZJBN0O8hwSNqal
	SwJvfdvYMIh58W0mDQ4LP+h2ZiiQjoRDDtt7T+mxdtK4CLNcotAcPzCO0d10TBogYpJNtIzPZGG
	FMrLWa/D63JJH+Dd8GscTD9sVGc07Qlw7qU903NzaXjYXYDxZphJuzv/PXpnBFdYgA9BSll/IoD
	prCoChDarVTz5eZTsQbpw=
X-Received: by 2002:a05:690e:a47:b0:67e:653b:313b with SMTP id
 956f58d0204a3-680500a39bamr2130581d50.16.1797019470777; Fri, 11 Dec 2026
 12:04:30 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com> <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
 <87mrqbyiow.wl-tiwai@suse.de> <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
 <871p7ny7fr.wl-tiwai@suse.de>
In-Reply-To: <871p7ny7fr.wl-tiwai@suse.de>
From: =?UTF-8?B?0JDQvdC00YDQtdC5INCQ0LvQtdC60YHQsNC90LTRgNC+0LI=?= <aladex@gmail.com>
Date: Fri, 11 Dec 2026 21:04:19 +0100
X-Gm-Features: Aa3M54r1xG1rDH2j3y5t5tNcrhenOEWhYfyDS6RUiDoZA080SjB-5_GeOQ5-94g
Message-ID: <CAJBC9hhuLexGJNxEZCg1=Y=-HB2tGU_FtfEtXCroP3D60CA4ww@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2
 volume ring work
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026, Takashi Iwai wrote:
> IMO, the dB info is a must.  Your argument above is biased too much
> with the experience on Windows, and that's not always what user
> requires.  With dB info, user-space can see and adapt whatever it
> should behave.

Fair point, I agree. I'll add a DB_RANGE TLV that matches the Windows
volume table, so the control reports the real dB value at every step.
The rest stays as it is: the 0..100 control, the table, and the ring
handling.

To keep the device display and the desktop volume in step, I'll look at
PipeWire instead. It already has a rule for this device, so that seems
like the right place to handle it.

I'll send v3 without the RFC tag.

Thanks,
Andrei
