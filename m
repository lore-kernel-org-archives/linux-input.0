Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197537;
	b=hoVBXSZ0RFUfrbDtQ/BCiFbna9WWMnVHlsRqD8Kjv4/JSoo3Q+RSSKB5G2FamjkI0CCs
	 +B3+2S7GghnWfr5VJJhZQ1VycGzVpewNv+pHhXgyY7hyziuM4JfCXGczi4QqKvBmgAWYB
	 nv5UoysHvAAV+6QmPlFwwYAYr77OlinhU8PL75iTBZQatfuwSpz2FmXmhBkzCGP6Vp9oB
	 WLpJAJye5f2XBaVgqkCpVn2bWQBMJaGpn0Dz3IzbeWKDw8055yYwiQsP7MQ6L77XSEt33
	 YO1WcH6rhUAWGIfoNIEb1h8e2vy1nQN6Z10daD0YNhlIhHE6ryUCLlHBD8Q8PZ3mzcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197537;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=zK3oK7XR0N84xI+rEIieIglXtXNAqBm955TsVWIaaZc=;
	b=mpXLjdZKY8ttDFHJRVBvsFGU5KjCsz8zp7suBIAYA8WyGbIrWxAJ9SfEVQfxOkxrrACR
	 SXSur8UdcK8qxVldZh8bjCQIZRwZa+VAcgvrnHab0+fUDNh5kfSswq7M1ehPRjMFFA4Zy
	 ubCqXaNAWhCXfXISNxSC8JsYl28vz03EBENHFkz+R9pLCbK0TIzsdtsEk5wnocBFgIne0
	 N1oWFaaJuD7xV2uM3j0u9MPKsGPIVk18yoS16/3jkqzIUxMzDFKyunQ3TP8Wc+aoFM2hs
	 0URRtrChDUAXenXgkFRfTKNQJdufvjnZn9/NAQ/mWO/77S9jAPMzIYHkcGLhr5JGK0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=CwqN1YsP;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26C1606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 11:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=CwqN1YsP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798197535; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=zK3oK7XR0N84xI+rEIieIglXtXNAqBm955TsVWIaaZc=;
 b=CwqN1YsPSlBR7+YhO4xhYiFlK+dEQWmgJ2Mp5VXoKkSHpfKQaV7eRF6drD4PAt6PNwSjT
 dH2+UVETylNQm/eem+D7otEGRhVW8oU44JYZUjXnYsElDnmaoa5EJnLD5G/SbKbBulWpYoR
 HADF4qYn5DZIfMUsCWXypaFdlk+U0RmVLidcrBPo9fEK3J0a6oJCf5YIaIqrpizUbaW0WkO
 9aasXJRA01zZjsvdNrcsFviuepXbuiPWCFZs0mY/jp5QELjviAcuKMmvV9mo/olOxV+CB6A
 q2SWWjFvAa/YH5zzHXs3yviV7yPSs85NEeEt6hj2lbJsl4DSWnITdiBuU7tA==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh3K0-FnQW0hPmtIN-3R4H;
	Fri, 25 Dec 2026 11:18:52 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 08:18:46 -0300
Message-Id: <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
To: "Ahmet Eray Karadag" <eraykrdg1@gmail.com>, <jikos@kernel.org>,
 <bentiss@kernel.org>
Cc: <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Brian
 Mak" <brian@bmak.me>
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
From: "Sofia Schneider" <sofia@schn.dev>
X-Mailer: aerc 0.22.0
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
In-Reply-To: <20261225023726.105514-2-eraykrdg1@gmail.com>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540skc-_IIGZ4
X-smtpcorp-track: Ez-NVGJVUUMX.qooqQy01VBjs.RBU8JArs4GU

On Thu Dec 24, 2026 at 11:37 PM -03, Ahmet Eray Karadag wrote:
> The mic mute button on the HyperX Cloud III Wireless mutes the microphone
> in hardware. The headset reports the new state in a vendor defined report=
,
> which the driver ignores, so userspace never learns that the microphone i=
s
> muted.
>
> Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
> toggle, so only send it when the reported state changes. The headset
> unmutes when it is powered off and the dongle reports that as well, so
> the state stays in sync across power cycles. This follows what hid-hyperx
> does for the QuadCast 2.

Hi Ahmet,

I previously tried to implement mute button reporting in the exact same
way, emitting KEY_MICMUTE, but soon discovered it was not feasible.

The HyperX Cloud III Wireless exposes a hardware ALSA "Mic Capture
Switch" via snd-usb-audio. When the microphone is muted via ALSA (for
example, from GNOME or with `amixer -c Wireless sset Mic nocap`), the
headset syncs its internal state with the incoming request, but also
echoes it over HID through the HYPERX_RESP_MUTE event. This causes the
driver to emit KEY_MICMUTE, which makes userspace (such as GNOME) toggle
the mic back to unmuted via snd-usb-audio, triggering another HID echo
and an infinite loop.

Since we can't differentiate between that HID echo and an actual button
press, there is no way to reliably implement this feature as far as I
know. As Brian's reply showed, it is also debatable whether this
behavior is even wanted by all users.

If you find a way around this limitation, please let me know so we can
discuss this further.

Best regards,
Sofia
