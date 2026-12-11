Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006265;
	b=OM7tOEmtYMPMYEmO6vs0NXK4zWWnRxPBh2loV7l3V2O2e3wFK0VhWiaUo6CF2tjEENgO
	 ++Bkb9U/6/zmCd6xf6G0DLEmQR+HX2SmOTWD3SDabW12bqODqWxXRR5IAHNX64aMcEUA1
	 /d9RfaiqWLw2ez6F9UEp6N7mV8K7cu9C0d3Uz+J8/pL29pIHRO8MrN+rH7fNN43HAEBpw
	 DQRhep+5ektgi6M+wropdJwVSxYt4QzfcljtZRpBWLvUQWj4Ky9B/7aBdAuQbAn+l2VCp
	 TJl0xDbZRVZCR55zIjvr9npqUDDgQudTvEIPGD60Ski9WsDmy4z8K9+SNXajDGIKFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006265;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R0lGkQHt0Blm+0O2OahqIIpW3Cf+raIwgYllQyj7ueo=;
	b=vZzcWzLsgwC/R7GaJM2PabIK4q3iow/n4L/BtpeU3ZBqUz1txmEx5KLRRxhW/um/bgDP
	 89tDST0fgrfEryXqAupXOA6DLUjUvUvITe5frID4SUmlA5kD2A3GUWMytHvyYfQDbzjfg
	 xm6ctLa//AbeHngqiWK7Hd+DFQ7GKczJVCeY+shRYFcf2Cff3so2E60B/X+LqKoKQwQZT
	 atZqpxCVOg1xjX3HQ7LZg9AyE8fwxozz7g0ZZvj5/B3eYRAx+TIjvOz1xOFjkWHJzd9Fx
	 ghD6IyP4zMg7NrVOaHT1JdcEmxjuDiTVOb1iNynrFaVGDbVQgPKuWUlQRKIrsFiudvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq+lxMXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E807606A31A;
	Fri, 11 Dec 2026 16:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq+lxMXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF96D1F01562;
	Fri, 11 Dec 2026 16:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006265;
	bh=R0lGkQHt0Blm+0O2OahqIIpW3Cf+raIwgYllQyj7ueo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Sq+lxMXirMKD6OE2QZeU81QupbV41OK7hmBPT8h/cOmWRv30lKnUS2B8q6sx4Ghbh
	 TuTVZHJiBA68wffltc5KDgKsjamzuQ3iJ+X38VfIoVbqEYmQBPwth8Tl2J8FDLoeUj
	 qNdMkT/npEar1Xs00RkbkgkSw02AdYeRWq5kAvIgg/v6JX481KAGHIbjzVzPDDTLMs
	 4r4YInkC6EXQ0ycumakcv5CjlkkEyHrddpGfO+CKbzX7k1osOeG4NIHnAIDjduAaGZ
	 EXzTLERljII5uW+Ml3mrUox5jzqH4z664bmHdG8uoi2l63bwzYJZYAhqGgvkVpJCb9
	 nUa6/93n02MTQ==
Date: Fri, 11 Dec 2026 17:24:22 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: =?ISO-8859-15?Q?Erik_H=E5kansson?= <erikhakan@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: steelseries: space Arctis 7 status requests
In-Reply-To: <20261024-feature-arctis7-v1-1-583951aa6583@gmail.com>
Message-ID: <85945779-n7oq-8rss-spo5-47r928004q72@xreary.bet>
References: <20261024-feature-arctis7-v1-1-583951aa6583@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sat, 24 Oct 2026, Erik H=E5kansson wrote:

> A user reports that the Arctis 7 (2018) frequently reports a battery
> capacity of 3% before returning the correct value about 30 ms later,
> causing false low-battery notifications. In the reporter's tests, this
> occurs when the receiver is connected through a USB hub, but not when
> connected directly to a root port.
>=20
> The driver sends connection (0x14) and battery (0x18) requests back to
> back. The spurious battery value, 0x03, matches the connection reply's
> connected value, suggesting that the firmware may return stale buffer
> contents when the requests arrive too close together.
>=20
> Add a 10 ms sleep between the requests. Arctis Sound Manager uses the
> same minimum spacing for this device family, citing the behaviour of
> the proprietary SteelSeries GG software in its configuration comments.
>=20
> The reporter tested both versions on CachyOS Linux 7.3.0 with receiver
> 1038:12ad behind a USB hub. During separate 60-second runs, the stock
> module produced eight false battery reports of 3%, whereas the patched
> module did not exhibit the issue.
>=20
> Reported and tested by a user who wishes to remain anonymous.
>=20
> Link: https://github.com/loteran/Arctis-Sound-Manager/blob/342194fb24873b=
343a4b38336aa14bffabfe6e09/src/arctis_sound_manager/devices/arctis_7.yaml#L=
2-L3
> Fixes: 7e749a797282 ("HID: steelseries: Add support for Arctis 7 (2018)")
> Signed-off-by: Erik H=E5kansson <erikhakan@gmail.com>
> Assisted-by: LLM
> ---
> Add spacing between the connection and battery requests to prevent
> spurious low-battery reports on the Arctis 7 (2018).

Pretty disgusting, but what can we do once the device behaves like this.

Thanks, applied.

--=20
Jiri Kosina
SUSE Labs

