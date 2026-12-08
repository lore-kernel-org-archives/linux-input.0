Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736516;
	b=fWQ8DmQaAe/gFF7YnNHbzOruQ7jenqgksKOmCEc5sbONlXp5zIuMq4IE15dicQ5HIJCy
	 zglqOn7U2CvKLY1GP9st6J0ZPG8gM0M8N6HmXQJ0s5EN8tsfBWrcWup5sTyTZkMQQ8KXB
	 Y0Y+FmreGu7l8F5GebBSSpHPG292M2VtJn1XP24wt12j525KhEt4WLGAmV9PcZUiP1thY
	 bloPzzTBz4PiolCSrF+s41bHdWDxdQwiTrY1k9khE0ao13TKRp5nl31sMAlbBsxp552DA
	 6X48miHMwtJfdcgpCxd/xXGLyPsl+Vxa6CagEPjzo0UZYM24qP7vlVpcP1+d5KCXQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
	b=oc70Il6nycL2tw3ASl2ldSlsdInA9I+T3ljQDgKox2aauMzmcS4cQWXiMEgFp6V2jQp2
	 aKka3I0tS5sX7tmVDpCPJLS9+7/2qhblOxux7ivT6w9JD/0iafQ1jOSJMg6SlxqrdG8xp
	 V6xLB18OWmnzIi4WtBfMWk1be/ABljm7QgUL/D2DbGZ+UVL+yP2X82DuP2v+7kLGRh1gu
	 X5NVrCeSpsjJCzO8y0NGspYySyvL6gjBv0rcNmaYSQ0qJfWo/pAlAuoc+JSvcCGKeW2dS
	 UIE0wpPD2jGIK24P+H+F4Nmy41morOsxQQmFJKbrwY82WbYsWWfPfF/2Cv3ZgZifljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0112606A334
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 13:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0112606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-389abda70cbso1187006eec.0
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 05:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796736515; x=1797341315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=pvTcxQrBjQMUkETGQ0LZygLH5XjK9zjspGJrid5aAncclCoNfgpT7mP8y6Ej13fsV+
         FwNftsGBv+Ih8XmeNNQrQGFGDxVXTQoKeUcwOtr6PQjKR7fiE1UUnDbOEZaalbP2eFej
         g7R4ZqrHowSxYmfQmSP0wZFXOSppuRP8tvj/iMJuV8prI8L1lclhdMw5cqOscag48VUz
         8ZLWH8VioO9HEJfbS6695S2V/0ZVIDeWW7YqHPKdAzwNwiz7x1yLa05EJR77XNztLcpC
         d+DoE8T1SHhPd8vDX3Ohk2bSh+M3AtoQWyO9WltuRvDSTqz8LdQ7O9Z2wDfiFNLdL4iS
         QYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736515; x=1797341315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=cST5msvKSKNmzE/lBsLmtywMJCtKRMGd9izxiibYaCaOP+eqpxBP9YgLrnZYcTep+I
         zle7CubUDMZe5gWTOH0Ssre4qt3MN4Q4AOkpq5aZmYXyVJg+0chrf/YX5ZFDBKNWLNlg
         menst5f7K62BgKdIGdkkjxEU8EOBmYdyCLMezL5x6j+vN0a/yP6YaV2fCjQ2PtAWx7yY
         Vtg1M7Ypv/tl8+lzHVRrJNNg97/ElGfI5+jA9jIEfzrbN3lgn11C5+ZR7nihNDxTwRx4
         gBZdAZKF6zx/w+tVpXbZgwMTw93gPkB0XzW563YGyGjriru+Ps0FywrU69PV/SvwbltP
         XvCA==
X-Forwarded-Encrypted: i=1; AL+hErG4QEnDjetnco9aj1jDOtjhiIueKEMssfZhPqfrFkb3Ic2EZ9NDMFzRdB6JZlR4JMRPH4zXTRCvmZjFGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2iOI+Xp9gQw1oIBMj/fJs02s44l0OwaQGu0J81brXnSuvB8M7
	CQI2nkX1S4mnSBdghkgx0ZtwrL8yaQHNMqolPSX5JPS85G+otYkgeTbai0VYVQotOlw=
X-Gm-Gg: AZFdTZfzLt8SF969iFmhMLOK8BkfqODA8XVR7/b/2m5UzH9jBlGBsuQCM7yOeuWmN1/
	JE3dCJXJoT39Xo7b/gnRG4npgFR5d1tZhw6ZwXulIkHSY4ORBQKaTY1zPQ2HsHPmHIWP3ZYo4o0
	KfDOjP9d+XSiPAgLBzvYETrsACmUnevIsAzC7WGg7AsMnCQnuUugSqLnuRqr1dc1VlIzmrw8Kiw
	r6G4sWC4nf4xbr5xjbHqR8hWI/0jr7drJtPn/d24VjgNrtL9VevB/7q8QLnrnWfPu0AWdgLvMwC
	a7bDVj2/88K3Pkgs+gqufY4R/pMUD58L23wiYvlDIRYHd3ecHlbzvhOhnqrDI/IADom32FAjkEi
	Y1sUk+mgmlCw+D22c9yN11Z61z8WP3+pxplQIyh7YHlTbJzAO9gZLrk32Go+W6Smbb0VIpxr+tY
	jiblDB45XPV8hR8KoBzdpamG/6ZpcXeFMYM3Zc53RNNYL/Z/aD0V2vB/DDKSCM7ZolzWXLHjEl7
	h6x/03DiquSoZKVVBqamFZcVPwvyxsJFvVd4O4mB7IlJxp6/Y8YVq959APaoNVblFlCb12CycGj
	DMHW4OY7gEsootl5Kl8RJqeroHBUnlBR+4vbDK5EKFrZov0Ng9LMVUJS4tHlcBobZNLWmKX/K+M
	T2g64TEPuBt7iceU/qQvWHSa5CGK5nRrS7TORB4X8U6NENgg=
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr13598985eec.40.1796736514616;
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm53667657eec.27.2026.12.08.05.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Message-ID: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
Date: Tue, 8 Dec 2026 06:28:32 -0700
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
> 
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?
> 
> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.

The goal is not specifically to use io_uring for tty connections, it's
to ensure that the kernel drivers are sane and predictable and allow the
use of proper nonblocking IO for any device type, really. We have a long
history of shitty and unreliable nonblock semantics, and let's not get
into the historical mistake that is O_NONBLOCK!

And while tty and model speeds are obviously low, there's no need to
equate io_uring usage with only being for the fastest and lowest of
lateancies. While it does do that, it's also just a generic async
interface that you should be able to use across any file type,
predictably.

I sent out 11 short series for this, with the hopes of closing all of
these gaps once and for all.

> Anyway, sashiko turned up a few issues, if you want to address them?

For sure, I'll take a look at them.

-- 
Jens Axboe
