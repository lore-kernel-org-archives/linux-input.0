Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848042;
	b=iWKA0SWeUHWAXhtus43baP/ejMO2RGu9EO9jyNTTNQspkjKVpsWPt1VHrdL8tbmzd26e
	 9JrNjfwkYwyjZB6GUCtOtVdNDXBK6qXFArJ0vA68xrwdTnpQtuMLggJVaKlSx2b3VxUxn
	 LZ/3JL7oqDpybL4tx7Cehv9lKVrVJrPvfkxxB2qUXa76eMBiPBif7iXzhte75YchNl2mx
	 FjMKKSqwG0c6DbJgi0TaHfMy0CjnBWvMtjfclSvwJL8dbwIJ3Fb1vQWWwXGsdgpKVlZWP
	 2P6G2zvzrSLvKQiMg66M/5thPGieFfH+s0b+ACc1YP8CCyApLKUMdxrCanVCc8HA7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
	b=O12XfbuN5LE45E7UXLYM2ndm2FstW1JNWr+WpHAPxWYGz2PRllqDexg6SMxT29M46Dn0
	 aK3YFcs8fG5WoPE+oU1uD+5hYolkK5yyMphqA5SKMIg5/Woe9Etd8zI0yUEl2I28+vghU
	 s/J9pzsOM/J4ELnHVbXeOAlrck8lrdCvRV+NvvtNLSL+9bK1fpXJuTUiQ+hVSnvFPOqIY
	 0UWTAiVek6/p5eTiWB573onx76Yyapqy6waEPXLw5MQUTqOk/5alPYIt6R0YsCo2KmkWY
	 3mJm9fU1fHfRaJTV3BggGFun30FFdLRtHcTssyamhSWMH4GnyxMyIpqAMuqbKLJRybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akTCPgCG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A131E606A685
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 00:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A131E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akTCPgCG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5281633f8f.1
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 16:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798848040; x=1799452840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
        b=akTCPgCGeX/q78ib1cYSXUBwYVgZwmgETep8WSJqqLUu3i7cvbQWDPxYuUctx0ERbp
         fviCoxRxX562p7rbGQPW1XRAw5+94+2J3tomGBipZbbUzJDpJVIzkoevuGwFuLW8kNcT
         9WmNIU9mTuPm+5+PaoxAv0uEQyhkSEoTSnH7DkRvso4mKfpsFxuqcHhC2/58zLDdSc0r
         NUiLrXb/0LSFOEsFxQ0DH3IXPTlJzPVcI2uufK26qsbY4aJV4lmKouLh6lI7eabrTZeW
         q2eE9aVsJWeOcQdwcjZzRg9565YrbGv4mGsz4DOa30No8oedhPG7aBnt44lsPgHNqqy5
         THcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798848040; x=1799452840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
        b=G57iJ+RBNfqH4SpMJFtZsGTxsyfMghXdHj49o+sDiLMI/2YNOhc6TlVEGh1L2ZNK2a
         u6huO2fixf+iEDXoRNBJtt1zZQUNigbZdoW83WTKMSVAH1dvXzlFjd0tr/LVBheN0cdW
         e+1dz51vyBLUgehJ8+hKNL/Wb0REFiFvjsSxKOZ8U1Dlh91iDDcFRaC5CON04g2EVK7K
         /MpKmxs72Fces7z+OckfNTHBua6SV5w/1OcS810T0lcga+s+zUzvDXSvT++5SqGqKQdA
         Hgobg92K2AYoa5EQiL7wajXEwowvHuI5ednOc+vCxsntrG+KTu04urjqynzAAltbPa8E
         uKUQ==
X-Forwarded-Encrypted: i=1; AL+hErE+B6/APvz9Hrt5+iuxQyfr+IFBCmbq0q7MEdCYxwzh0PehFB65YJT94ICydqwj9wLtNx9OHutUx6XXqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDzVLARiVnyy7Wf+OHLtgqxm6EW2YxMKRstN5CV6iZQgPb8Log
	6QOj5M5s6Y0gbrQzNEmlaasHlMXZPAHDH6mYmsbnM2jnZOAGbYElaoyg
X-Gm-Gg: AZFdTZd8nERbZCeAxTUWZyK3LrEyOkX/MNLHG0ZhCxU8rziKAXc24HbcEoOZr62T3Me
	H/On0SpTtOfm4DZmIDpBOFmZa5YGhPH+JrFO3PhoY/c+22PL0QPI0Fu7Lw8vtdvYW3TcXL+Biv5
	nT6nJLsEmyKlxASh7K48xk7x5TUfgmRdxxivZvZpxlolRzyaitefmV75rfaOpQnJ2eGPeXbTm58
	6oUQdnSY32/umN9xTAMH0ew62jm+YLI2aoSOJt6gihjxlyBIp9D211kaH6mglxQwrZgFOVVXUTk
	FuQvsXj0xHj3hfyY6U6QTdpQxw5jsBZPHALCr47e4W8z+mN42UOfR6E60eLIviGd/6M9rFfNg4j
	XgvGcorjkoAncYk5DPLui21gTTtgMG0NXM0GEDU14pJY2Xw0HYaYy5o5qeG4YgqTbtBTB13GfSq
	odIrtO2EfHl6CNAb2Oj3xlHC3nBj0o0/SbxNzMsrrp2ogln5cg14nz6T7/meJqo8A3ER6N/t4Dr
	aJQDj4wKEMP/zfImuUmPk8K7YG1U3NLPJskCueIAttwpy4CqXnWes/0+mAc0hjxTVsrAZuN9ceO
	TwIjDoofRdy0BH/1kj37wyHgdgU+uygKRi1TPsciqF1RpSgeWkK+NujIKTs9ItSm9v2qN5j97ZY
	QFtthziMVv8sOcw0QMTEp/Ucs81wgClxbWOhnmLHkten6dyJExjTHz5TtBFDK5Zg=
X-Received: by 2002:a05:6000:2204:b0:4f1:4b2b:660a with SMTP id ffacd0b85a97d-4f14b2b6b39mr52670925f8f.17.1798848039790;
        Fri, 01 Jan 2027 16:00:39 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm79286285f8f.1.2027.01.01.16.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:00:38 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Tomas Leypold <tomas@leypold.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] usbhid: logitech bolt (046d:c548) spuriously wakes system from suspend
Date: Sat,  2 Jan 2027 01:00:29 +0100
Message-ID: <20270102000029.311512-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <5a6e9d44-52ca-4707-5b72-66d92dd799c4@leypold.cz>
References: <5a6e9d44-52ca-4707-5b72-66d92dd799c4@leypold.cz>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Aug 10, 2026, Tomas Leypold wrote:
> Tried unbinding each of the four interfaces on its own, only interface
> 0 makes a difference.

Hi,

I have the same problem with an MX Keys S on a Bolt receiver, on a Lenovo
Legion Pro 5 16ARX8 with S3 and kernel 7.3.10 (Fedora), which has the
ALWAYS_POLL quirk. I think I found the cause: the Num Lock LED.

input_dev_suspend() turns off all active LEDs. The keyboard answers that
with a HID++ event, and if the receiver is already suspended by then, it
signals a remote wakeup. Interface 0 is the one with the LEDs, so that
would fit what you saw.

This is from usbmon, during a suspend that was aborted just before S3. I
did not touch the keyboard or the mouse:

  465.56  the interrupt URBs on all four interfaces are killed
  466.96  interface 2: 11 01 0e 00 00 00 ...

That is an event from device 1 (the MX Keys S), feature index 0x0e, which
is LOCK KEY STATE (0x4220) on this keyboard. The zero payload is what it
sends when Num Lock goes off.

Other things I checked:

  - With the system awake, sending the LED off report to interface 0
    through hidraw gives the same event after 0.5 to 1 s, 4 out of 4
    times. If the LED is already off, there is no event.
  - With Num Lock off and remote wakeup still enabled, the laptop stayed
    asleep until I woke it with the keyboard or mouse. I have only tried
    this once.

With Num Lock on it does not fail every time. Some suspends are aborted,
and others reach S3 and wake up within a few seconds.

Tomas, is Num Lock or Caps Lock on when it happens for you, and does
turning it off help?

I don't know what the right fix is. Could the LEDs be left alone for
devices that can wake the system, or be turned off early enough for the
answer to arrive before the device is suspended?

I can test patches. I used an AI assistant (Claude) for the debugging and
to help write this mail.

Lenart
