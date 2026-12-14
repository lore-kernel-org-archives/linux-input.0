Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221821;
	b=gwSRBmaF8r5/gPI3pnrUt6RUstH9dyJ7LxRUKIeybEs9OJ34SykEff1EKmTUogIr212h
	 EOoqqN7eNlA8pFGDG7/uO6J7T2BSUZDu7uyxpuUsO6bJKnBUbpfhQOtwBsck3eo65vqoj
	 BPk6HxmVEkEAAsmUNCnhZatk38UpAXlaZHMYhI3Cw0TQBVjr1xy59a5QmsyRBNlHhCBjJ
	 OATxC8GF8U4vFbkxJ8QfZSzB48l1BNG8T/nlulF47Rl/OdS79JRwbsQFeKzd6c+atSRCU
	 7AYH1plVqlk0VqLRgM/k5au3GhjFiJ2qIBjWVzPHDvbb4agt4JwNb1/fW+N+W1QDVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KODJU+nldOd+uUkPmJZO08iSoxzI0eT2ngRF/tZ1IZg=;
	b=GYeeUIXy9w2MZpqDWrhEl9rkg2mabimqlbNQU9QpdBPXcMQvd7mfJb/6zwhLmrEDuX2w
	 UvVOX9BvzeM9+SlnaBNFkyNCz1C/3v8T7Qh9fBr1z1a/1qzRBv8yB2MWfEG+UvZ8ev9dB
	 AG5V/Jc1Z6teeOg6A+c2G7XmUw3tj5+ZT1nzaXFIZLwV1pI3MtomqJl3xv3AJ8j6BBnW5
	 Do2xTo3zCXauJcyEfV7vGARxKjZ3TcpYZ1X3aWVGmrwIjvqqwh7T5rkmw4BoPJhiMpyJo
	 qDXxEsw1sh1pCJWGDJ1ByVP891mxTV9o3WMETxOTEVYa25mazUJ+iK+xr+KgmyqsMHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IdidZeSo;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7978E606A327
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 04:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7978E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IdidZeSo
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-861598e3f88so3857092a34.3
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 20:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797221820; x=1797826620; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KODJU+nldOd+uUkPmJZO08iSoxzI0eT2ngRF/tZ1IZg=;
        b=IdidZeSoYDNBRSq8G2eUQFnA+jtJe/kWfQ7yHEnEicZ8sYjzst032B5oCR0z4A+v8y
         jO0/8pr+xKt0rU5gLFWnOgfpMCpZzKfRPRmr43mB3+UArMO6esYI9+UdB6WFf4b4Q/Kd
         grXZU32XLgekff1ZnEh4ZCXtFg/QHn0PXlI7UdCA31B3r8g6eiZLLUqug+R9vc2sZqVM
         UAa2E6aw+Zm11+f4j2myKvQx5hiIStKRy6Xxn8XNZD1lHW4l9/71mzfzeQlaHWCWw79h
         aBGl8TZqfO7aJTIB/VXvbSYO2HBF+oWOvbECDB/hsv9BzxO9T80gzxfn8h+/5Uf2kkxe
         7N3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221820; x=1797826620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KODJU+nldOd+uUkPmJZO08iSoxzI0eT2ngRF/tZ1IZg=;
        b=PAPPyEjk7cWj6L+0GgTY2EdtXUqS03zHLVoltRKko4V18HdvxvE2AKMXYv3bn+fx7t
         UhuK0FB1oHbXNAgAcQPI0vG8O34TvzKE8uFzaZPzEBDeQfNtrMUz84a61P/B93JNfwrT
         vwpg23qBala2wr4OdgUA1ttmU4XZiRPU2OjZXYG32YEnWQSSLz3jml6ZkR1K8ZO0FGfA
         cx64SKOQzssNajUmMAP6m3Sqt4PxeRY6jQ7x+79CPIrj1itHtAao/pkF04BBLK/LqYAj
         kC0cOdT9MmQyvTQAiCuc7lRt6H4xb7Df84o+To0dyUKSv9WVK9+TQo0mDUzJkWuAJkFR
         HzQQ==
X-Forwarded-Encrypted: i=1; AL+hErFtSQFcumMrmaUDRYOWVOnDYYdKuT5M5q1CcvZcrAEmP+ATw/qjXPNeLC6evglXtz5C5EK/Ksr83zN2gQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8F6X8HCV3Delg8wImmi0T9nKdSEUPnoEcLjT65qReAXiTTBPzy
	3RZOcZ8e1bZAHQYPcsaEYtolkyBuUPTblHGqmouXEeo9qheOyKzzW5m7YO9pZkktW2ipQ9e6q/w
	HYA8Df66koQ==
X-Received: from oaoc15.prod.google.com ([2002:a05:6870:b28f:b0:4ad:bde3:7f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:221a:b0:71a:fdba:b5c
 with SMTP id 006d021491bc7-71c623deed6mr5512090eaf.53.1797221820238; Sun, 13
 Dec 2026 20:17:00 -0800 (PST)
Date: Sun, 13 Dec 2026 20:16:58 -0800
In-Reply-To: <1f216dd5f65171e22d76c3659a548885@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210144727.1265192-1-li.richking@gmail.com> <1f216dd5f65171e22d76c3659a548885@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214041658.816781-1-irogers@google.com>
Subject: Re: [PATCH] fixp-arith: Keep the 16-bit negative peak in range
From: Ian Rogers <irogers@google.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, liruijian <li.richking@gmail.com>
Cc: akpm@linux-foundation.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026 at 5:39 PM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> Arithmetic right shift rounds negative numbers toward negative infinity,
> so it biases every negative angle by -1, not just the -90 degree peak.
> Using signed division fixp_sin32(degrees) / 0x10000 instead keeps
> fixp_sin16() symmetric within [-0x7fff, 0x7fff] and avoids pulling
> <linux/minmax.h> into fixp-arith.h. Since the divisor is a constant
> power of two, the compiler turns it into a shift-with-bias, so it is
> just as cheap as clamping with max().

Thanks for digging further into fixp-arith.h and for the review, Dmitry!
+1 to fixing this in include/linux/fixp-arith.h using
fixp_sin32(degrees) / 0x10000.

FWIW, beyond eliminating the -1 negative-angle asymmetry across all
non-zero entries in sin_table[] (every sin_table[1..90] entry has
non-zero low 16 bits), keeping fixp_sin16() within [-0x7fff, 0x7fff]
also prevents a 16-bit signed wraparound in
drivers/hid/hid-logitech-hidpp.c:hidpp_ff_upload_effect(): for
FF_CONSTANT and FF_RAMP when level is -32768 (S16_MIN) and direction
maps to 270 degrees (0xc000), (-32768 * -32768) >> 15 produces +32768
(0x8000), which wraps back to -32768 in the 16-bit params[6..7]/
params[8..9] fields. With -32767 it stays +32767 (0x7fff).

Happy to review v2 once you respin with Dmitry's suggestions.

Thanks,
Ian
