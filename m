Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127461;
	b=OUx4FCKUpwAb1lcHFDOvUbq8KoT3b1+ye2kL1bdY+ut8qFmuv+NWHqAtt+rhx5HQOdeB
	 p7l67g2A/qdud17GVWXeO3TNOiSsvMtMzoApfm+tAwR+85QTHf7Vyyn0KKV1r/yjpUHDK
	 Rj2ZuyxBcvE3I58EsdDg22DmuuJiZZBgza3CG0s4Dh9vxaZnnBFjhAnYffIPYVZzRmuZx
	 JCd4w0xnO1MTA7X05d91XUHsGCjLt2pKBLJEj3sEuGV6pyDKWNiDtHcEujAdBPjlytN0W
	 quIfJddOcXvWj1cgy3UbObHzvWzZA6JlJf+rnaUMaAdIgWfC3ZaF6dxnyvNyUJwRaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127461;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=cL5KUjW56hiT8nitwluRHNhHoEx5a0AvsW81Su1utnY=;
	b=2zbFwSfLwVvEkgV8KcEWUPfkOfXnMY4/w3utlOPxw1pyZt8CvDNTT9brPP8XQpn/A588
	 mnbnK10irSfDQmUEonCGKcsO4aon76h/+vMaadQRmAv8UlJFE0zsmb7vE8WBg+9z3MvjM
	 8uYSdxhhu4s9PRmFoALl4hEhIQRItsJaTajdzRy5CcTzav5z9APEonJ72dG52oSKuD8yz
	 w4q13qF8VT7Bl1jgZsFEwpImfsWum14Idnf451TCfsvVo0Q5ZoNMY1mJkyOwDtL1IfD4u
	 m4HFN+CjNoLR1DTUSR58pMKEPg7LV3Px4HJHQQBzVz/co+iSylvd2dEEr35rQ8ybCmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRES2El3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80171606A31A;
	Tue,  1 Dec 2026 12:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRES2El3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48941F00898;
	Tue,  1 Dec 2026 12:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127461;
	bh=cL5KUjW56hiT8nitwluRHNhHoEx5a0AvsW81Su1utnY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NRES2El3ICtr1MeYkkfHpRUFO5wxAwzyw47dcoBMNzFs09/RF64bEafghKacadUzn
	 NgWUsVNnhkP1lqRDURup8hhDt5DD9/Qt7wawQTEugiFeOvYS7pmdpwOG9hYj/qy7Uv
	 CIzBkWMY7CSOjsKGPVvGSxg6E02kk7qC5o0ij4shP7fr/AeOGf5k3ujDGCtxE1cSfG
	 lmgeOpYj7G06/ZMt2hMDOSFVJkzUY3jvEX7cKtiAc4O+iw8ARKZGZethC9xsITQQxn
	 AHV9a7bjbLy0ll3FuRFfMHZEA1cZgGIh+96OUpesTK+eKP8DAGblvgs7Dagfj9Qeh7
	 p5abXJSJWaLUw==
Date: Tue, 1 Dec 2026 13:17:38 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jaret Varn <jav26122@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, Sriman Achanta <srimanachanta@gmail.com>, 
    =?ISO-8859-15?Q?Erik_H=E5kansson?= <erikhakan@gmail.com>, 
    Martin Oberleiter <martin.oberleiter@netixx.it>
Subject: Re: [PATCH] HID: steelseries: Add support for Arctis Pro Wireless
In-Reply-To: <20261102-hid-arctis-pro-wireless-v1-1-109500e36f5b@gmail.com>
Message-ID: <8n1q1r9q-0287-0818-r3oq-r90nno1462sq@xreary.bet>
References: <20261102-hid-arctis-pro-wireless-v1-1-109500e36f5b@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 2 Nov 2026, Jaret Varn via B4 Relay wrote:

> From: Jaret Varn <jav26122@gmail.com>
> 
> The Arctis Pro Wireless base station (USB ID 1038:1290) answers status
> queries on HID interface 0, but the driver does not know the device, so
> the headset battery is not reported to userspace.
> 
> Sending 0x41 0xaa returns the connection state in the first byte: 0x04
> when the headset is connected and 0x02 when it is switched off. Sending
> 0x40 0xaa returns the battery level on a 0-4 scale. The replies do not
> echo the request. The second byte was 0x02 in every connection reply
> and 0x00 in every battery reply, including while swapping the headset
> battery and the spare battery in the base station, so use it to tell
> the two replies apart.
> 
> The base station keeps reporting the last battery level after the
> headset is switched off, and reports 0 if it powered up with the
> headset off, so only update the level while the headset is connected.
> No unsolicited reports were seen on either HID interface, so rely on
> the existing periodic status polling.
> 
> The base station drops a query that arrives while it is still
> answering the previous one: sending the two queries back to back left
> most polls unanswered, and the base station then stopped answering at
> all until it was reset. Wait 100 ms between them. The connection reply
> arrives within 3 ms, and a 50 ms gap was already reliable in testing.
> 
> Add USB ID 1038:1290 to the driver's device tables.
> 
> Signed-off-by: Jaret Varn <jav26122@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

