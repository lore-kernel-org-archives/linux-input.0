Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813645;
	b=ppvPVD0gnZRM31VLbMZGNCFYeJmX55K+/ZzV9+pqDzhzZg9KRrUHjNwX4ge4XnngzOqu
	 RLDgbEpr/y3NsIGJhM0wZOAtSJfoqlLR8ZmL1t0EVUBngexTkpenc303hyyxUd6dyol5b
	 huB5nMqmaLgll2rIKlUe6YgWU2GTAH38Wbp98XOCslEzW9OuqbRtsnCCDV6yLzOEgm5Uc
	 zFmsuM9K+qcDuciO4vWtMak0R0SJYW+QXAsZXnJeqeOzGpEFyTwuqCGKjrjc9c2yGLdlH
	 F/7HS5ndvz61aaT/m+/Udd+vk1t/dGd4og9nnPcNAVgHYGCGtKhhdJ6197f2HAr5arw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lsh3mXyDTZve+ThZoMOkoPtjIUB8p9jmpvvK26+nrSc=;
	b=xkIlj8BzU5JnVj/4rWPkzTr8IoX7Y8F7xJrhpdrup0BQj/4xG5IXAl3R+EZBhACbkWkY
	 m0TNSyI3zBpougaVuxQ5ZRt+BXMfp9gLBTOvcdA3qYirrjK67id2myFVc9A1laWip0sVA
	 TGObWXuG6WJJx59ZS75ga5mkxOrUE2fZKwnoVFVGaULAxF4ejEx6qlopuhBtChaJHxfiB
	 I+T9kheBZH4BilQWQSydRMmaw1PNj9KW0xrgl3ZClpD9rcWkqfHdsvWIlZycfQxm5hgFk
	 g5vW2u1fB/YOV6clzkk+CV1DcSukeY6hFbuwTkIuiUuVtv3VIWT/FeOuroWGyzaKMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f7qq6F/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC915606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7qq6F/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536091F000C4;
	Fri,  1 Jan 2027 14:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798813644;
	bh=lsh3mXyDTZve+ThZoMOkoPtjIUB8p9jmpvvK26+nrSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f7qq6F/JSnKZlv4BHDln+2eNp4hYag6cN5ZEsnhNpPYQIcMfXb0b0qwCZQY5uDjyB
	 jEb+bXxhOCL6WeQk1qwTftsHFahQdy6BPo/vd5qvT/i+mQE+lt7xmC6Y2oIiSktWe0
	 oGBhViY8drUq+dWPCSu7mZcwIwcF49B9CYEVVSkIdYnF4uCVhHAfR8G56oJTVTW7Es
	 Yu73SllZpj0Ff7gvOKrH9nEuq7cpcrQMtnZC/qyEXP+EwOwtrTgqCRHtJyGbU+XntR
	 2s7+qqOyAkJxsn5gvXr3D9mbBRiVoTwdog4mkB/tFXehK9+2giuGVD191hQcQopAen
	 xgnddTeEpxZ9g==
Message-ID: <sashiko-outbox-294776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] HID: logitech-hidpp: skip touch reports without
 an available MT slot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Geels" <dmitriy.geels@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101140911.72570-3-dmitriy.geels@gmail.com>
References: <20270101140911.72570-1-dmitriy.geels@gmail.com>
 <20270101140911.72570-3-dmitriy.geels@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 14:27:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: logitech-hidpp: missing Fixes trailer on wtp_touch_event()
  bug fix
--

commit bb24ff18ee37d39f49a8923069ffbc9ecd32c60e
Author: Dmitriy Geels <dmitriy.geels@gmail.com>

> HID: logitech-hidpp: skip touch reports without an available MT slot
>
> If a new contact ID arrives while all slots are occupied, the slot
> lookup returns -1. Selecting an invalid slot leaves the previous slot
> selected, so further events could update an unrelated contact.
>
> Skip this contact and let frame synchronization retire unused slots.
>
> This is an AI-assisted patch.
>
> Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>

[Severity: Low]
This fixes the unchecked input_mt_get_slot_by_key() return in
wtp_touch_event().  Should this include:

  Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech h=
id++ devices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101140911.7257=
0-1-dmitriy.geels@gmail.com?part=3D2
