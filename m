Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352195;
	b=bfVyraO8P4fWSJNs7ia2V69/ftvlh+0e0+XD06iGG/m6d+rtvaVPVhb97Z63kLF4p/xV
	 GmdXhGWRP9GJgTNvqeFf6tVdjDZ+EMyj0fUviSAGU5sSj27xqB2xoU8dYnOZme0Yaq2nZ
	 KotdDrGPxgqGm7YuaQh/BGRUMQAjx/Nxv2Ht3ZQOfePyyxMOBLagdaHdKshN39wykuScc
	 ouyE60ZHhj2G3MgpCKdghNsjEkdV1Wv9lXNHvCRZ9MtC9x5vifdBBnmFM6UZnvxaHx16y
	 aFjbtSODotCm2p2ccF8ODRnqKkoI2/LDCClD7TW8X0w0pfVVjvVUlwRN/j7SFKnKQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=YmLpYsYuJMEMgvEhbpugzEusKtTz4VgAMVtNlDSWqjU=;
	b=qz7mbc+gNjI+UhaKchHEkIxTUkzYCcKgtHCbFTWQ1g1dPUiPX4ADhWwTTuXTZp16iYgF
	 f341A2N7XHpXOD6Z8j/FX7LfJgfqwv5mnba2yn3o8Ll7E+1t0eZFidsw89rC5GEet6s2e
	 YL3BLjFs+QdTpWLEoO2ywHF3wY+aAq2ESIKGNDxznvlwglVpWO4bqaOY4F0tSaZGuvcrg
	 KU381ECbZNtJ01C6w3Fg9rcQE7RB5X6wpUBmypl2jhEJrg6NnSF68MP6HxdQD6tzUpaZ5
	 Famk5v/Rs/B324KKdIuIJFsnk3e4JyDve0CdOrZqqi7xjgz9SMcIfse4M/CZFJXv4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxgmUzBF;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBDA606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 06:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxgmUzBF
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so5207088c88.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352194; x=1798956994; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmLpYsYuJMEMgvEhbpugzEusKtTz4VgAMVtNlDSWqjU=;
        b=LxgmUzBFWMhuYj76TSNuVIFfnFqs5E+EgvHI/kAqgJRvHYZjqhxVAwjTMYM9XxElSH
         1MVFKi1gCgs3GQI0LOFpka0o5r0QGzeaO5tm5uwbClgCxiRrRNd2oFZrYUkYJEofk78A
         08WTUreeMALSgpj/gdsr6H+/AtaxdIrz+oiRlH9zb4ZWmIhyQlqnUGmhz8kVegfyZLy2
         mZFJrGCMnxwr5Hx2jvINssfEz0ck9/QTF7YXBiXmMoWqRGiAycE5YtpPBVqJCSZdLPM8
         ClGJaWe8tpllB98vg6SBtGEjXLUGpxpvxaK86jvxMOm6rwKsPuZ5Z9ZtQQMdisHPxiau
         mv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352194; x=1798956994;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YmLpYsYuJMEMgvEhbpugzEusKtTz4VgAMVtNlDSWqjU=;
        b=R3eFOaY60ioEZUEthUhvt+JIzFe4faIuO+FNeBhkHnblzbViyKB4AvBs0IRhCf52ib
         OwNoqlMmKBP7OubgWOPmHaFsqZHBp5KJ8xikGpa8y0TZOWy6rMjMBJh4oHyzFwEyN0yK
         4Ux3tG12k47BXxd7BS+O8T/Mfirp5hcIjpjypBD5xy4ooAT6l5NfMfK3s/lJ9rhIy24c
         OAu3r8NrgN3IX9l8RUKBiBlsdtjPOXazOHHVK7gvyEC0IOL/s4qAQnGY21sjbNmG2764
         Tfvm5KTtdAIX5Fi7IphpsDXtPhayC7Yj9FeQ+VqbfItDOkircfNQbp+09nxrR+cpBBpK
         kQ0A==
X-Forwarded-Encrypted: i=1; AL+hErFid35qS5LVJ6qYzm2NFizzgGjbSA0G46apgceYy10DfzPy/wRiKYbOdVjaEUTFNFiZ/9L1ObWjDGwwmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3O/30MVLeIqsQVvwWnuOZ5EpUQUzMiPbSYgOffxjqhq7g7nzx
	U1bQJcAkInPxZ30d+xe1BYUMxLnt4o1IjTK01C7vl/1jk5q2RwExnsx+
X-Gm-Gg: AZFdTZfiEUhKOxavSC6DpgdCNPxt5tR8sN66ljEL2n8Sk7bE85lLgwIHZxxMa3dA+gS
	oVoh4wQ1j32uMdiBqdv6aZ6+6bGZLWSX7FvARUJoSGWFu8MYigIP+13kvTet2v5rLk8Fpa3li8v
	c7rd9zNZ7E0ZAOAjosBOuvYUG07Qmh5YGVkQ9nTKL69qqmWyJfWnSDzYbT2BFiqaz1KnSrX1gNN
	gPRB3KV7R9vL9xQQHRvmYZO8omB9RZXvHYHvcPcSZpRzndka3yzws5ZP2U9tf/2Ej6KVoO/QLfe
	rYTP1AgW003c5VwVLUgreK9VksBMV0J84+Cpsx+yLW4yQyQW9azxgV4Mi/5YZdNB/n/ENYAGczq
	GYHzvhuUYh13akCXXVfT7vNPoUWQQH9IMP7YPclKMdSoi3Y0dJlRVvMCZ5MRsst0M4Z/NDCX5JR
	pYDePlz+olMYpOFTWPgRYdTT//XDWCRWBKyByKsn0Vjv1WM8x3U4KFBNVedOEjl1rW5f6UPbzup
	RcEJXq9OtumD4CRLAk8z5OdqUyvDEXoZS8EdbhZvxP2Ia9QW6c7/MS54oS+vCFdPLvjK1OvOjGZ
	bZ+ZQ38A+wlaF1FPLI9ugo9WkfDwZ4plLbNAKlUjLjLqA3xQikMF2xlTMaSPVrpCj08KIquIbtz
	2SMAUfPRsFaj0PmA=
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1ed4:a15 with SMTP id a92af1059eb24-1c9b731b864mr15596778c88.15.1798352194053;
        Sat, 26 Dec 2026 22:16:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm70090711c88.15.2026.12.26.22.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:16:32 -0800 (PST)
Date: Sat, 26 Dec 2026 22:16:31 -0800
Message-ID: <9ae1761486e8e9d01203591edd5896d1@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Guangshuo Li <lgs201920130244@gmail.com>
Cc: Sanjay Govind <sanjay.govind9@gmail.com>,
	Vicki Pfau <vi@endrift.com>,
	Kees Cook <kees@kernel.org>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Dmitriy Zharov <contact@zharov.dev>,
	Qbeliw Tanaka <q.tanaka@gmx.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Ted Mielczarek <ted@mielczarek.org>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - ignore short Xbox One packets
In-Reply-To: <20260708135939.774433-1-lgs201920130244@gmail.com>
References: <20260708135939.774433-1-lgs201920130244@gmail.com>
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

Hi Guangshuo,

On Wed, Jul 08, 2026 at 09:59:39PM +0800, Guangshuo Li wrote:
> xpadone_process_packet() parses Xbox One reports from fixed offsets in
> the interrupt transfer buffer.
>
> A malformed device can complete an interrupt transfer with a short
> actual_length. The transfer buffer is reused across URBs, so bytes beyond
> actual_length can still contain data left by a previous, longer transfer.
> Without checking the received length, the parser can report stale button,
> axis or paddle state as if it belonged to the new packet.
>
> A previous fix added bounds checking for the len-relative Share button
> access. Add length checks for the fixed-offset Xbox One packet fields as
> well, and skip optional extended fields when the corresponding bytes are
> not present.
>
> Fixes: 1a48ff81b391 ("Input: xpad - add support for Xbox One controllers")
> Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
...
> @@ -1035,8 +1035,14 @@ static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char
>  	struct input_dev *dev = xpad->dev;
>  	bool do_sync = false;
>  
> +	if (!len)
> +		return;
> +
>  	/* the xbox button has its own special report */
>  	if (data[0] == GIP_CMD_VIRTUAL_KEY) {
> +		if (len < 3)
> +			return;
> +
>  		/*
>  		 * The Xbox One S controller requires these reports to be
>  		 * acked otherwise it continues sending them forever and
> @@ -1044,6 +1050,8 @@ static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char
>  		 */
>  		if (data[1] == (GIP_OPT_ACK | GIP_OPT_INTERNAL))
>  			xpadone_ack_mode_report(xpad, data[2]);
> +		if (len < 5)
> +			return;

Every GIP packet has a 4-byte header, so we can check "if (len < 4)"
once at the top instead of "!len". For GIP_CMD_VIRTUAL_KEY, check
"if (len < 5)" once before calling xpadone_ack_mode_report(); there is
no reason to ack a malformed 3- or 4-byte packet.

...
>  		/* paddle handling */
>  		/* based on SDL's SDL_hidapi_xboxone.c */
>  		if (xpad->mapping & MAP_PADDLES) {
>  			if (xpad->packet_type == PKT_XBE1) {
> +				if (len < 33)
> +					goto no_paddles;
...
> -
> +no_paddles:
>  		do_sync = true;
>  	}

Instead of adding a "goto no_paddles" inside this long if/else chain,
could we convert xpadone_process_packet() to a switch on data[0] and
split the per-command and paddle handling into small helpers? Each
helper can validate its own length at entry and call input_sync()
directly, which drops "do_sync" (and fixes the double input_sync() on
GIP_CMD_VIRTUAL_KEY) and avoids the goto.

Thanks.

-- 
Dmitry
