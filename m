Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798349652;
	b=rbn3+W7ppxjWdmMl9V63rCBGjMjlqBjD7Lv5PdiI+gu+GQItW3BSZPYbyuNF2UvOdBZ6
	 HAOy17sCwjawThbK08CnDKd6hU7ZcnRVRb4PupY9rFoqHMz1GoHS4IbkjnlPnrV8wJ+uF
	 LRzvPCqTuJqZvCMGXvMjy11Nhtk5i3maMB0TFcFMndWsSU7aRjW0O0ChMUtn7NgbEclg4
	 /y1PQhyodx6yWoWe/Kf7rPnKEReLYhjtDC0z9LiV9/+RFYCQIscimZBrGIF40WIBE8ve1
	 hi+i0zG0g60WB/sZ8YuT0SfBQjhIOU1AEWp93Uov9curQFSUIU5Gcpn1OaBrZhZuMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798349652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=HKK1x2LnVU6daJcRnaosxdvBCzIzr8C+m/M3xn3OiLc=;
	b=fV4EnXaFYpG5xUYbLaqN+/Xy2EFWQG5pAiDnD8KCwx2vOrJsXxsKzOViezyl07B0BR6w
	 rUWUJ/id8BXrCRD8ks/3cE+7weQvoc6M1Jo9oFSqaGf+1TN0yvvH6ad8iQjCl55BjU3xd
	 voNIGKvQnT9s99s4968tYyRsm/r7bSeivJjgNnXaKt/I9TzvAkAreH4uM2vPW6f/n6d3E
	 OmG97a3fW73oPO99X5JjvPUby3kFnvHJMpsg2XxUioq0u95JU+y5brceFV3Ao/frqeo56
	 9uDfoi3zVlUSBqQVyhJQoE1gLXvsPyNsw7kDHn6jhlltEI7WbTN+tdL6eO3L5E+hMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFSlRBSE;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16C3606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFSlRBSE
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so163055eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798349651; x=1798954451; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKK1x2LnVU6daJcRnaosxdvBCzIzr8C+m/M3xn3OiLc=;
        b=JFSlRBSEWa2/vtyJJYHSGk7Rxxg3vITYoKXiaWH0z0o0XnGkrEurHKjcPhpjLyfNMI
         hNELosTR1b2qLrtLA0eeodQ0t+ULW2lsnD6AIl8rd3uMB80YMODrkmkBkl5s94WKEjoZ
         DZDijstwV6hfrDSrOyMKe5lAEmwMr/4pEluXx9Li02sgYFnFlLuAXuosFFLHdA5iQtX8
         3mOb/F9DEh8MCkQLdl9KX51oJhkIr1kkmNT39QCWEJnHizK9aF0/941HRaU9+DgXegZP
         bZ72jIYReXxtUsiiJgf0AAr31MWiVPKOxrf4ZbaIbGc0r3zUEN6vRNuOjnx7up12zVxy
         OvWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798349651; x=1798954451;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HKK1x2LnVU6daJcRnaosxdvBCzIzr8C+m/M3xn3OiLc=;
        b=Ygkutzb6mRFaQf0XB0kWWWlQT8P2JJuTkAYs5Z8IE7yf2PbG1dfhhA7BFZ7Q8hoPZ5
         dDrnLMtZNpPFuYcjYGr5Cv4zgIrvioLw+4LNHYoc9ueLd+SB5gjJoKpoIjmFDo0Gng3l
         F93xyadbxWR1oXTo1er0aQRB1r9WsHwLBLshwACH396Gq3YXcrTww16KerM6rrACAMrs
         R/ji6y6Eje35LXnPW6TfYaAmkwZ7rkoyis6GA9TIUQMoSbAt0LfioJjK5BU+AWlrwowa
         xjX4I3+ztag9+mCnizhPD173GJdj316t277YWIIAZIpZ4iRom9ZifBNapsFysoT/DPg0
         qMwA==
X-Gm-Message-State: AB4q+uHMjDVY7SQx+sJdrAdxBoGrcCdu3xEns5/Kp9BAysXoFbTpoe9i
	9Algyt3yAjqqWCUk38f1jpUwyBauz4NxqFYhMngMjALMs9OEh2kuPMqt
X-Gm-Gg: AZFdTZc98Bw09wgdy7OVkCUvpSKs9EwMu0EPog1GVoYPAxxmGP1/RBwqSQD2++Wb5td
	NhZE+WE3lGBk7h/O3FqcXOPGjsC+MwnxsffcnGqb7aNPaV1xognXo6YJTVcojCTmRpmRD/sWtSD
	6JQI+0z0zAdH2XNxx+5TFxTT6ykDRYY1NLZ91BT2Z+TZhEAVxO6wAQNNxGA8k7RhMa2lf7rzBg2
	lCpFMdiWTegrvDVoU1INjZZYxsWd0uKYmbptF/iFGESnoSrIJfl8+ZrzHSBl1IlMUOjvspA35lk
	flIwgX4LwJ79vgj9SX+NO4hfl5x7U32F3OsvJhlY18uuR/S6hqlcnDEWLi1M31zOsOM6R807nSx
	OeikjbOQbopGeaiMkKcDP+Ct8/KgcGdvdEEB1AGlbOM6sVFnNx+C7eHzYBImU6jUuOYjK652Cw3
	tQYWWYNk/cwTLRBvKE6oM8n28SGrktUp0/OtPWQtgKQeDh8dlN/JCSOwop4x5lwRiBg1iNXdwhC
	AJ6O2IY+GoA5l3kxV42CDXDLlAaQAt4yGewoeEs4H0UVTq5rhkU+Lo+diYBOIz3uXx7/32QJQ4y
	xUD1RgUlZuKBD1FmX2ahxoxQGJD29IdmhxI/KVVfHk0+25m2EBshFWzrRMzJI2cxNIe+2kAuqHc
	r+Gngb5K4FRIbdhs=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr23519909eec.21.1798349650773;
        Sat, 26 Dec 2026 21:34:10 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm49725924eec.0.2026.12.26.21.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:34:09 -0800 (PST)
Date: Sat, 26 Dec 2026 21:34:09 -0800
Message-ID: <6028ccd0e29566a37274339f4b18a194@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Elliott Tyson <planetlinux98@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vicki Pfau <vi@endrift.com>
Subject: Re: [PATCH] Input: xpad - scale Xbox One rumble to the 0-100 GIP range
In-Reply-To: <20261116195500.107990-1-planetlinux98@gmail.com>
References: <20261116195500.107990-1-planetlinux98@gmail.com>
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

Hi Elliott,

On Mon, Nov 16, 2026 at 02:53:58PM -0500, Elliott Tyson wrote:
> The GIP rumble command takes actuator levels from 0 to 100, but
> xpad_play_effect() converts the 16-bit FF_RUMBLE magnitudes by dividing
> by 512, which yields levels up to 127.
>
> Not all pads handle out-of-range levels. On a PowerA XBX Spectra
> Enhanced Wired Controller (20d6:4002), levels 1 to 100 produce
> proportional rumble, 101 produces almost none, and 110 to 127 produce
> only weak rumble. Any effect above about 78% of full magnitude,
> including full-strength rumble, is therefore barely noticeable on this
> pad.
>
> Scale the magnitudes to 0-100 instead. This is the range used by SDL's
> HIDAPI Xbox One driver and by the xbox_gip driver currently under
> review on linux-input. Intermediate magnitudes now map to
> proportionally lower levels than before; for example, half magnitude
> sends 50 instead of 64.
>
> The problem was diagnosed and this patch written with the help of an AI
> coding assistant (Claude). The submitter tested it on the hardware
> above and reviewed the change.
>
> Fixes: 2a6d7527b35c ("Input: xpad - update Xbox One Force Feedback Support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elliott Tyson <planetlinux98@gmail.com>

I switched 0xffff to U16_MAX, dropped Cc: stable since this has been
like that for 11 years and changes mid-range rumble scaling on existing
controllers, and applied to for-linus.

Thanks.

-- 
Dmitry
