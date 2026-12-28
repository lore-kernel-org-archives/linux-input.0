Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473689;
	b=opqv+PdQ3CNByRb0sWlyEM/fVz3dSj8WsJmnT9dUEGNSThL+KuXE9HJQ6VyyAA/OdUST
	 IQanRnXc3dEP6+RwZdYAxUkpCtqH7QdVSKkFPQM2xHXzlCbshJcKHQehnuzs16pglA2vz
	 Ck1fxBAOFXTIB88x8sDKZXQoqSd7qvTTn1J52MPe4CJKZrWh/rf3l1STz3vabI8frGUFV
	 uSn0MmKTFX1EgoHspN8ASi5D7osV785uf+46F2wGlsltfASHfrFYSnBTgMO/YwWVuM9uk
	 VGf92RRIUNbFmqc0UtptaTc8GJTlYJVnTALhY9/a6Vy+QflGvps3xXGXBNL1ek+taUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473689;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kdThVbMaJU7X5ViB9VhYuouPWbdN86iL1Bf90r1ZP+k=;
	b=1PhpOgQOqEaz3ZsjMJPQkQsZ6eUOdt75jZhk3OvoPxoCjIj7XCj32PpUrPBNlrt6ytke
	 48keeL9UUzynsqCKGx2AEa1oJFM4DnIflLotdT43qKsxLafHqkaK6+/TrMjdCtymLof/q
	 kL6CtG31hdvGfr1/dvWex6ft6WWcoiMA3TrtDzRQS5C5h4VdKJiXjZs4J5huemBNEqs0t
	 oUOQvvv+x+oo+lEWCcqf1CtVHwd7xqgleJ6LlbNXb1tTuEiQninotM1eFKvNXVbZZxtCN
	 hYqzQ75UIsVkv1LBgDNr3OQf3b8aKSV4dcMgA1vLYNlAueb3agjiPH7wC9CeKENerMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cZ8EkIgI;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ECC606A683;
	Mon, 28 Dec 2026 16:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07ECC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cZ8EkIgI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798473686; x=1798732886;
	bh=kdThVbMaJU7X5ViB9VhYuouPWbdN86iL1Bf90r1ZP+k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=cZ8EkIgIom9fI9AYP8JvuGail6xvBSLcqcXGOcfs+BDHLC2MFnV+nEwiGkYROuHcL
	 o72akT3uh+9rRk2IyWMe/VSIpAODP61P5k7zEbFK6mlDQR1KTvNJgILvQFGkxcJ5Ai
	 jRy5brz3wWquem0hD2AGU/oBiATrMSZJ1J/Vp2cLzylRlohs6N23ybl5TydbSxqXqk
	 sdwuzByGzpIebAgvt4Tnt2owxVDhS4q5gMAbNXWFCM3HmXJEUtMTOZKGa0SqlJmY8P
	 +VqrECRa0Q2N39R8wOcCvBuJZGQlf9KB6Vuu1pV+U130P5/6zTTnFnwnTll8YDUUWP
	 u6H1XD9ZcvMgQ==
Date: Mon, 28 Dec 2026 16:00:52 +0000
To: Karlos Abel <kabel@voidship.net>
From: CKMz17 <CKMz17@protonmail.com>
Cc: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, Henrique de Moraes Holschuh <hmh@hmh.eng.br>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, "ibm-acpi-devel@lists.sourceforge.net" <ibm-acpi-devel@lists.sourceforge.net>, "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Sync initial switch states
Message-ID: <2k2eIBI1Roojs3A6fAVtqh770YbDkNe2pFFD2h7ldMmKV7KcQt6c6DvO5nRbOrbVnPtgue5Jw7uZzpkw1z9m-edJsk1fHvO2EAKI4mmb3Ok=@protonmail.com>
Feedback-ID: 244945115:user:proton
X-Pm-Message-ID: 482df925f7b3236abacafd5236d118c8416fe8d2
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

This is a reply to the patch at
https://lore.kernel.org/r/20261014014409.14579-1-kabel@voidship.net/
sent as a new thread because my webmail can't set In-Reply-To.

I hit this on my ThinkPad with 6.18.68 (Arch linux-lts), which already
has the backport of c1d13bfdb9c7 ("Input: always accept EV_SYN in
input_event()"). Radios soft-blocked at boot get unblocked once per
boot. Xorg sets the keyboard LEDs after login, and that first
SYN_REPORT delivers the stale SW_RFKILL_ALL=3D1 to rfkill-input.

I tested the same fix, an input_sync() right after the initial switch
reports, on 6.18.68 with rfkill.master_switch_mode=3D0 removed from the
command line. Writing one SYN_REPORT to the "ThinkPad Extra Buttons"
device from a text console no longer returns anything, and Bluetooth
stays blocked after login. Without the fix the same write returns
EV_SW SW_RFKILL_ALL 1 and Bluetooth gets unblocked.

The input core change is in mainline now, so this patch can go in on
its own. Could it be applied? It already has the Fixes: tag and the
stable Cc.

I used an LLM for the analysis and the reproducer. The test ran on my
laptop.

#regzbot introduced: 0cd587735205
#regzbot title: thinkpad_acpi: stale switch event unblocks radios
#regzbot fix: platform/x86: thinkpad_acpi: Sync initial switch states

Thanks
