Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351159;
	b=tlHHE9d14SjNcbsWxE1/YVDi3qAVdZ6zxx8kkTo5JKwGhwFNs46p/OHtVg2uBloDlfLR
	 L1HGqOeNeVd5u9INkA0yFIeNArLLq/qX2cN65AH2cJEJ/PLdwGrQMhUS6jyTN45zDxLqv
	 4RrbgZA0N8qkHkEORZKSR5bOq3uzvoz2y8RztOM+nVhG3dNjGkfIKb8WcMvmUJSwWOvFk
	 2OoSsrAmW5nqPtzXenrTiCWrMvdqvIE2fcb+KbG7KnLkSe7wDCgkvLj0LbTcpIPQtepr2
	 G2denY/f9rboFce1Y9ICbFRph5fVr+P0aR9L1PIzp6AxMPSD7+E+6EALTFKhRuGhvvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=uVbnwkFSYfsiTkft1SafwOOR+5TqhZEK6MqWPuXgcos=;
	b=bNItNGcDOYEBA6DU3jhE0M8KCownZ+dqa4e79TmMhakBF17A82+Qt8i3dpuNkb9bo+fW
	 S0B4NVcu49Up6T5pbqOfSkC9ck57uG4hcgbWSTdm3JkEPNHjwBlU8nyQq+feTkWOXxjol
	 KdVgs3JEdkr8nRWSZZWq58Hc9EFsdWJFZJQ3JwAIDfrhK3bAuK3BznuowvU147Kn/iLBv
	 wkWRbdYX3TQrlOmlK4polOpUYtP80paayt7AXLZt8ABKcfTBMJcX2YfBvP+760bufwY9Q
	 qM2pJEQHPuUCyRhmw7jbIjVekzeonmpcRJbQVNHGKwxI90u7dhAUfDQisTA6o6XQwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhM4XyMC;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02934606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02934606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhM4XyMC
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d6231bbce7so1791711c88.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351158; x=1798955958; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVbnwkFSYfsiTkft1SafwOOR+5TqhZEK6MqWPuXgcos=;
        b=VhM4XyMC0n0nRXRULTwKW0fwDlGTPSbtjNwFq4MBuiiysW5Z73U/+aMXhRaLeg5+uz
         YxaknnIFfnBbVqYtugLFDT7SoZnMsTPGgXkD671vU4fISnu5WDMovhTclf5btVjIbQYo
         3E5Q2I28hL03Z3M0mQsePFxH/KkQhvu9WqUkseb2Y9tTE/C+zE3/iX/Rwz/EnojPkDOv
         3+4v6rKeqebnjH3IMFVM0kozdN2IfHgIMyalN5uT5OvBP4rEsHQx+T4pcOK8Tp4xp9QS
         nE9EH8mBh70jbkcReU/Ssx/vqO9e8leC0+1dzaWRv/Ya7DN9nFHNoGN5TEEIIjFFadli
         FL5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351158; x=1798955958;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uVbnwkFSYfsiTkft1SafwOOR+5TqhZEK6MqWPuXgcos=;
        b=Pa5Wi+xxQLia6n3s8FsZoxcnR2bDNY/HROgqnCUn3ijuVBjBc/m0EEKkn2vvZIR/KX
         8+dnPs27E3jx/oOPT8ppbDHtTATWlaNvWq4xrWfxixrkIDPIhGrc5rVrCHzsEzbzFZWa
         vqh+mil4sCPcjOReYnEF28aaH+686/zwKqKgIKm1+r1/OmT53srlAhtYFsA9X2PodcAk
         Fq2JMImdfxj+7cH8AjftV5NA/rxPuDQSC9TrDWlA9AUdE4xAVxJXL0NpYA17wVXqfctC
         Byix0heZTzaRh9wuFm4eeGHIESwsYooiwsx3TkNwxdQBP9VlrJdi8wXR6ud7kjwnhxOR
         spWg==
X-Gm-Message-State: AB4q+uGJD/+qWnimSAs4IpAy4hZ4sQOSgYq1zw1RY6zWkZ+S40yN+NWD
	ERS1SntxFM24gWj8CR0yXc7slJTdIyViJF+tKs5cOvEdpT/NV/AR209AIm7wLw==
X-Gm-Gg: AZFdTZf4SnKoN7w2Iu6MhxoBk+bqRijO+vG+wYrhBD2o0PB2zdAmyWhZwWNm1kmN3pK
	xI8REm74DtXyEJwrI1J3myaWZ/L8N6jPmvyvA1ESqhjs0Nj5ES7OPg7xQDTngVFP7Wxd0KRyONy
	d1la1JOTrLerI6UuGT28E1FUWq31H0zbYM6XlmYYa4wqHkBXh56tltk7hVwhswW68mnN4Tj1II2
	umo5MJNcwjm8lvUCoXOk1c24WX8AqWSxBQhCjU1tjqWUIMD4CxBcThnfFYxzfTCwD0jcSbY1ic8
	nki/IFsg0WW+gipbmuYA2u8g00zwxvdf8i0r4Zf79LW4wa6Ln+VJB0oLq1BwqqiC/w2I0hzEq6H
	57oWfK3/U7JgUFDiygusDYi93Xp0/lEYWok63pOTrk8bNttT5TZj1ay/HZMJju0trlm0Tyv+Lg2
	ElMqV7xcCcfkdwsf2gc6Mp06CDvfGqf4EaP6JbhRgOMtCdfXoyZb/BEbEHWeT8x0Bvvk3u8OuLD
	aMxzreT2Jh3T43nvS6M6LcYzhgWOiCVX8RzwXWvADwlgjmeNcqbSw42cr3SB1xuFNNh5MpgwuI0
	5U2Fj5zzWbGG+c8B42NUXULOpoCGs4azCoOZMGxrq+IMtMeKfwSkoTE2wDkeFSNcgsJK5PyH1T/
	JfdBOCuK4lvIH3Fw7iNyrqi9EZB8mR4fQg7H3
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr14958828eec.29.1798351157987;
        Sat, 26 Dec 2026 21:59:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm29707040eec.11.2026.12.26.21.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:59:15 -0800 (PST)
Date: Sat, 26 Dec 2026 21:59:14 -0800
Message-ID: <9da12a1e512b103112226a1e960e6c21@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ishaan Dandekar <ishaan.dandekar@gmail.com>
Cc: linux-input@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v3] Input: xpad - add support for generic clone X-Input gamepads
In-Reply-To: <20260727124307.11155-1-ishaan.dandekar@gmail.com>
References: <20260727124307.11155-1-ishaan.dandekar@gmail.com>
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

On Mon, Jul 27, 2026 at 06:13:07PM +0530, Ishaan Dandekar wrote:
> This device exposes a vendor-specific Xbox 360 interface (0283:0001)
> but was previously ignored by the driver, causing it to fall back to
> a generic hid interface. Adding its ID to xpad_device and xpad_table
> allows it to initialize correctly as an X-Input gamepad.
>
> Signed-off-by: Ishaan Dandekar <ishaan.dandekar@gmail.com>

Applied, thank you.

-- 
Dmitry
