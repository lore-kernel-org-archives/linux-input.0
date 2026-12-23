Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987111;
	b=yyANtOC07odb6ySF0Da/KsrMnJrdHS2oXFcjs0f6ecoCKBqykSKZF0zyIcQw8qrpLXOH
	 PW3BuhcnOEpaMNt/l/mPTf0NBRCAKxuoyyKWM0Ao1+ADYPg1r0WM3X9Oki2tfeZwGqlC3
	 kMTL0yOWPeqFLv/NvTiSP8o63ch6xYJyjZ9uPaablVBRlhH0yQRarOEMa5ekukCGBdMXO
	 /6UQ8lHcrW8n1rOJxwHaQbZp97I0N5e1CXfkt9IIvavuFVjM6jnMQpwX+E3rUiFbUGDMD
	 7N42HPgnEk0Kn4b0U2zCAV/5Xw7OLN0kO+0PMT2KlvaVs5r3VOPR8AEP0o8M1lUHDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vT93bu9IxFS8em/4wwYbbdD+KvRU4iffzfllDEarQlo=;
	b=Q7G+6aTdH7bYnGQtgd+JwyvNQ8VYbJN99E0laNM5VhthUXXG9cveByvdY0tggAptbciM
	 eUhPaUCU32gvceXfnIZwBPawVTli+Yh0DgLwaCVTraeHoQfse+AHoK1VQvZjt6KNNZAh1
	 W0xpcDWu2X2gzGWczhacWQI0Um6tdi/dg4v6h4/Wp8Zph4t5LwGOoF7dgoAhxyKXFiJN4
	 JFmoXQNcawKBrFHJWpkkqlv9q05U3h8GM9kMeRPmWirjlQvARXjE4MB6HoM00euZq48eF
	 EwPeC9M3VSNLBSH5MWyE/HngXEjQ/IWHxGdnYjp6EJg4J7S1hHgdLPXX1XWPjUkjgpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpXwpKqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD54606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpXwpKqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6FE1F000D9;
	Wed, 23 Dec 2026 00:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987111;
	bh=vT93bu9IxFS8em/4wwYbbdD+KvRU4iffzfllDEarQlo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BpXwpKqS2xlEenVOLCyoegWZNVJ6TDiieHhixFS9ePtzH6qYaZUVqzihlDHVBEadw
	 kekh7iglcSPe5BkJ04hC4o2YKv5KFfcue8dat8MFOb9r8YYKZW8SODqcb3L9U6Qzhk
	 nirAR7t68N83uOzEcOHCKxm6fAieNCh5/c3oOE8grOEI876DyhEnOQWQy/GxqM/SKg
	 mwe9WpVcuc/qP8V0/x/vtzrTnYiQy8WTWgOxfO0ahNpOQBOoKBIwSHghGSGGMwXezd
	 AB5g3XpUwFazCA8ZH66jhSMmvT2B5w2sar6uYx3WgVAnMA1c631OhDbp1XheIePmHg
	 ql9HjWI/fYY3Q==
Message-ID: <sashiko-outbox-285220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] selftests/hid: add test for Lenovo Yoga Pro 7a
 Force Pad (04F3:3355)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Iheb Eddine BADRANI" <ihebeddine@badrani.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261223004231.74857-5-ihebeddine@badrani.xyz>
References: <20261223004231.74857-1-ihebeddine@badrani.xyz>
 <20261223004231.74857-5-ihebeddine@badrani.xyz>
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
Date: Wed, 23 Dec 2026 00:51:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/hid: test_input_applications() misses isolation and
  suffix checks
--

commit 243f99b635f48ff566ef6b37cd1bbc335e9d3425
Author: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>

selftests/hid: add test for Lenovo Yoga Pro 7a Force Pad (04F3:3355)

This commit adds a hid-multitouch selftest for the Elan Force Pad (04F3:335=
5)
that checks for its Touch Pad, Mouse, and Stylus input devices.

> diff --git a/tools/testing/selftests/hid/tests/test_multitouch.py b/tools=
/testing/selftests/hid/tests/test_multitouch.py
> index 7897340118b43..54527a47244ae 100644
> --- a/tools/testing/selftests/hid/tests/test_multitouch.py
> +++ b/tools/testing/selftests/hid/tests/test_multitouch.py
> @@ -2163,6 +2163,23 @@ class Testelan_04f3_313a(BaseTest.TestPTP):
>          )
> =20
> =20
> +class Testelan_04f3_3355(BaseTest.TestPTP):

[ ... ]

> +    def test_input_applications(self):
> +        """Verify Mouse, Touchpad, and Stylus are isolated into distinct=
 input devices."""
> +        uhdev =3D self.uhdev
> +        assert uhdev.get_evdev("Touch Pad") is not None
> +        assert uhdev.get_evdev("Mouse") is not None
> +        assert uhdev.get_evdev("Stylus") is not None

[Severity: Medium]
Does test_input_applications() actually verify that Mouse, Touchpad, and
Stylus are isolated into distinct input devices?

BaseDevice.get_evdev() in tools/testing/selftests/hid/tests/base_device.py
skips application matching and returns the sole node whenever only one input
device exists:

tools/testing/selftests/hid/tests/base_device.py:BaseDevice.get_evdev() {
    ...
        if len(self._input_nodes) =3D=3D 1:
            evdev =3D self._input_nodes[0]
            if self.match_evdev_rule(application, evdev.libevdev):
                return evdev.libevdev
    ...
}

Even with multiple nodes, Mouse and Stylus in application_matches have no
excluded event codes, so a merged node satisfies multiple get_evdev()
lookups and returns the same instance.  All three assertions would still
pass if the collections collapsed or merged onto one evdev node.

Because get_evdev() matches only on capability bits, the test also does
not verify the expected Mouse, Touchpad, and Stylus device name suffixes.

Capturing the three returned evdev objects, asserting they are mutually
distinct (for example len({tp, mouse, stylus}) =3D=3D 3), and checking their
name suffixes would cover both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223004231.7485=
7-1-ihebeddine@badrani.xyz?part=3D4
