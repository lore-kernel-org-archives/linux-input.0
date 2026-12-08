Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733163;
	b=MFz2XARHNPK2KfPG9DiG6V7LSgSXj43P70kEfaiXaAp1KxknvwanjbeDmbhvZd8pCx1Y
	 2v7O+vywQbFQbwvKzwAtwPh3XtO4hzVWNMWzXreXp3Jzd0z40t/dNkr1wQ8tPQv48u9Q/
	 gTm9e2QBT4Jei/cU8vOCXHraFr10olPzgIgDJAdxtsQbo5rffzTcGRhCaQ2XJSZ3Jdsa7
	 mBPtXvacxrlkVpPIjcCIr8PYwLhNzV/P//zSOFeHFLmzpDiYq1hWmuKZKgv65jqttMVyC
	 PbJDIb9K1SVm5tELP26y5QK9xIYkpsq1JOZZcaiaausxrvwB6Ah4dMQ7aaCDXq8P+bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733163;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Date:MIME-Version:User-Agent:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=S0YOGhIm8B1u0P7mMmH6b0V4/EBNj2bQoZBviMYKSW0=;
	b=p7TcV1/IgcAAD6WtvaKEeR2hz6I8VlOfP1a8Zgjor9gNZcHvpK2/82C4YksDOf0R7hGq
	 DqzCht53Dd2pACV8hjmGyMTmTB+K+0rX/fPTQUgRAf9gnJdqunyiQy51U7FRB8lOQru6S
	 8AwYyeaGEzWbLntecasS5cihl2BHBoL3nowyIXrCZG3kAkyyd10i0kxYCipMyBVPQ56US
	 w5iqHU3TOL1VB4e9CfVnJHKjfpyalS2wfwneM+xTTjelXZiFiwpr5efneK1/c7+5gykSi
	 CgdsjHm6qOq73aSm7grhfk1XdD9g5VLtDPxI6HCwYr/oS8XP5xA3tr/bpoQBlqWIhrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WOeGOcbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A312606A31D;
	Tue,  8 Dec 2026 12:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A312606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WOeGOcbW
ARC-Seal: i=1; a=rsa-sha256; t=1796733138; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=QhEO2bviho9I3TmamKDFCdU60LPZgbNwv2HItB/3yQOH2fxXaSA7wd54yyITBwYbgSzeMU/uLo2SLBH9snd8fQXXFawIZqrwtu7iYpZ/vfTUK2dwkm/M67aw42Q7wTpdpAPr2e6SdluMVuvzlOWwI3Su5ocmJZ2PSd6AK9w2ogo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796733138; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=S0YOGhIm8B1u0P7mMmH6b0V4/EBNj2bQoZBviMYKSW0=; 
	b=SYKnmWZC6za8Ac6JRu0B/MK/Kr5jIfZmWN+CSDMqFDGcZG7bdWIOyKOup088coiU7i3oJBw1NL326OY9LZdzVbthQvGs+kMk0v9WZjey7BNxQMrGo5UxlNCJEYoDQbcHs1asqeTsEs524kHYCgzuNoWPFmltlOH7YLJ68lPQmFc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=WOeGOcbW1BXfEOuntE5mmD18uDRBIpHly96fmfRmUuEcu9mKC438QAEr3aASf8RnBQ+CJPoh3G0Cv9POLSnvomTormwUs11IWHH9+U774fLJePR8JnCTO9TMqU9l4R/qFjQmCUKxrPGcjcr6K2T6dUo+ZsEqffxBAlcqNuXqYWttyjHYbXQGn/jT6nYMVt+SAjdtXDMwZlwL6WY35O0uZaiC4Q6sKld5R0aFhjNoKa89ld9+8evt4fA2+x3GiV5b/NMNRDWiFLa8C3fCKrjkNv8BSMdHL/zAlhNb/Otq2zVsgP5jd0VFIQBw8NrIxKb94byuohL1NQuOOcmSTg0EVw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=S0YOGhIm8B1u0P7mMmH6b0V4/EBNj2bQoZBviMYKSW0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179673313510921.427406647134944;
	Tue, 8 Dec 2026 04:32:15 -0800 (PST)
Message-ID: <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe>
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes
 while sysfs is disabled
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>, Jiri
 Kosina <jikos@kernel.org>,  Benjamin Tissoires	 <bentiss@kernel.org>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>, James Ye <jye836@gmail.com>, Armin Wolf	
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261207210156.3639516-6-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com>
	 <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe>
	 <20261207210156.3639516-6-aambrozewicz@nvidia.com>
Content-Type: multipart/mixed; boundary="=-f5UhV9LWrKXZm+zkhrLO"
Date: Tue, 08 Dec 2026 20:26:31 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.721.71
X-ZohoMailClient: External

--=-f5UhV9LWrKXZm+zkhrLO
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian,

On Mon, 2026-12-07 at 22:01 +0100, Adrian Ambrozewicz wrote:
> Hi Rong,
>=20
> On Tue, Dec 08, 2026 at 12:21:35AM +0800, Rong Zhang wrote:
> > I am actually planing to submit a series to align the behavior between
> > multi_intensity and brightness. Since it will anyway conflict with
> > yours, could you kindly integrate my patches into your series?
>=20
> Thanks for sending it [1]. Both series change multi_intensity_store(),
> so one has to go on top of the other.

Sashiko found some flaws [2] in my series' PATCH 3. I've had some ideas
on improving the LED trigger core to address them, but they aren't likely
to get into this cycle anyway. I don't want to postpone your series, as
the cycle is about to close.

Could you please arrange them like:

   My PATCH 1-2
   Your PATCH 1-3
   My PATCH 3 with only `guard(mutex) led_update_brightness()' and no Fixes=
:
   tag, see the attachment

I really want the led_update_brightness() behavior to enter this cycle so
that in the next cycle I can continue on improving multicolor LED drivers
(especially pdx86 ones) to get rid of subled_info[].intensity
manipulation.

>=20
> Our three patches are Cc stable, and our 2/3 backports to 6.12 and 6.18
> with no change to its lines. Rebased onto your series, it would also
> depend on your 2/3 there, and your 3/3 cannot stand in for it in those
> trees: it calls led_trigger_remove_hw_control() and
> led_trigger_is_hw_controlled(), which they do not have.

Since both calls have to be stripped away, there should be no blocker I
guess? You can add Cc: stable to my PATCH 1-2 so that they are backported
as needed.

>=20
> So I would rather keep this series to the three fixes and suggest that
> yours goes on top of it. Rebased, your 2/3 would turn our check into a
> plain "return -EBUSY;", and your 3/3 would drop its own copy of it.
> Lee, Pavel, if you prefer another order, please let us know.
>=20
> [1] https://lore.kernel.org/r/20261208-mcled-brightness-get-v1-0-d21cdff4=
8269@rong.moe

[2] https://sashiko.dev/#/patchset/20261208-mcled-brightness-get-v1-0-d21cd=
ff48269@rong.moe?part=3D3

>=20
> Adrian

I think I forgot to do so: For this patch, taking the advantage of
guard():

Reviewed-by: Rong Zhang <i@rong.moe>

Thanks,
Rong

--=-f5UhV9LWrKXZm+zkhrLO
Content-Disposition: attachment;
	filename*0=0003-leds-multicolor-update-brightness-when-reading-multi_int;
	filename*1=ensity.patch
Content-Type: text/x-patch;
	name*0=0003-leds-multicolor-update-brightness-when-reading-multi_intensi;
	name*1=ty.patch; charset="UTF-8"
Content-Transfer-Encoding: base64

RnJvbSAtIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBSb25nIFpoYW5nIDxpQHJvbmcu
bW9lPgpEYXRlOiBUdWUsIDA4IERlYyAyMDI2IDE5OjM5OjIyICswODAwClN1YmplY3Q6IFtQQVRD
SCB2MiAzLzNdIGxlZHM6IG11bHRpY29sb3I6IFVwZGF0ZSBicmlnaHRuZXNzIHdoZW4gcmVhZGlu
ZyBtdWx0aV9pbnRlbnNpdHkKTUlNRS1WZXJzaW9uOiAxLjAKQ29udGVudC1UeXBlOiB0ZXh0L3Bs
YWluOyBjaGFyc2V0PSJ1dGYtOCIKQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogN2JpdApNZXNz
YWdlLUlkOiA8MjAyNjEyMDgtbWNsZWQtYnJpZ2h0bmVzcy1nZXQtdjItMy05OGFlMTc5YWIwYzhA
cm9uZy5tb2U+CgpSZWFkaW5nIG11bHRpX2ludGVuc2l0eSBkb2VzIG5vdCBjYWxsIGxlZF91cGRh
dGVfYnJpZ2h0bmVzcygpLCBjYXVzaW5nCmEgbG90IG9mIGRyaXZlcnMgdG8gaGF2ZSB0byBkaXJl
Y3RseSBtYW5pcHVsYXRlIHN1YmxlZF9pbmZvW10uaW50ZW5zaXR5Cm9uIGV2ZW50IHdpdGhvdXQg
YW55IHByb3BlciBzZXJpYWxpemF0aW9uLCByYXRoZXIgdGhhbiBjYWNoaW5nIHRoZSBldmVudAph
bmQgZGVmZXJyaW5nIHRoZSB1cGRhdGUgdG8gdGhlIGJyaWdodG5lc3NfZ2V0KCkgY2FsbGJhY2sg
KG9yIHF1ZXJ5aW5nCnRoZSBoYXJkd2FyZSBpbiB0aGUgc2FpZCBjYWxsYmFjaykuCgpOb3RlIHRo
YXQgd3JpdGluZyB0byB0aGUgYXR0cmlidXRlIGdvZXMgdGhyb3VnaCBsZWRfc2V0X2JyaWdodG5l
c3MoKSwgc28KdGhlIGRpdmVyZ2VuY2UgYmV0d2VlbiB0aGUgc2hvdyBhbmQgc3RvcmUgY2FsbGJh
Y2tzIGlzIHF1aXRlIGNvbmZ1c2luZwphbmQgaW5jb252ZW5pZW50LgoKQnkgY2FsbGluZyBsZWRf
dXBkYXRlX2JyaWdodG5lc3MoKSBvbiByZWFkLCBkcml2ZXJzIGNhbiBzdG9wCm1hbmlwdWxhdGlu
ZyBzdWJsZWRfaW5mb1tdLmludGVuc2l0eSBhbmQgZ2V0IHJpZCBvZiByYWNlIGNvbmRpdGlvbnMu
CgpTaWduZWQtb2ZmLWJ5OiBSb25nIFpoYW5nIDxpQHJvbmcubW9lPgotLS0KVGhpcyBzZXJpZXMg
aGFzbid0IGNvbnZlcnQgYW55IGRyaXZlciB5ZXQuIEkgcGxhbiB0byBzdWJtaXQgYSBmb2xsb3ct
dXAKc2VyaWVzIHRvIGdldCByaWQgb2YgZXhpc3Rpbmcgc3VibGVkX2luZm9bXS5pbnRlbnNpdHkg
bWFuaXB1bGF0aW9ucy4KLS0tCiBkcml2ZXJzL2xlZHMvbGVkLWNsYXNzLW11bHRpY29sb3IuYyB8
IDQgKysrKwogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvbGVkcy9sZWQtY2xhc3MtbXVsdGljb2xvci5jIGIvZHJpdmVycy9sZWRzL2xlZC1jbGFz
cy1tdWx0aWNvbG9yLmMKaW5kZXggNTczMTlmNjNjN2ZkLi42NTk4ZTRiZmMyMTAgMTAwNjQ0Ci0t
LSBhL2RyaXZlcnMvbGVkcy9sZWQtY2xhc3MtbXVsdGljb2xvci5jCisrKyBiL2RyaXZlcnMvbGVk
cy9sZWQtY2xhc3MtbXVsdGljb2xvci5jCkBAIC0xMTMsNiArMTEzLDEwIEBAIHN0YXRpYyBzc2l6
ZV90IG11bHRpX2ludGVuc2l0eV9zaG93KHN0cnVjdCBkZXZpY2UgKmRldiwKIAlpbnQgbGVuID0g
MDsKIAlpbnQgaTsKIAorCWd1YXJkKG11dGV4KSgmbGVkX2NkZXYtPmxlZF9hY2Nlc3MpOworCisJ
bGVkX3VwZGF0ZV9icmlnaHRuZXNzKGxlZF9jZGV2KTsKKwogCWZvciAoaSA9IDA7IGkgPCBtY2xl
ZF9jZGV2LT5udW1fY29sb3JzOyBpKyspCiAJCWxlbiArPSBzeXNmc19lbWl0X2F0KGJ1ZiwgbGVu
LCAiJXUgIiwgbWNsZWRfY2Rldi0+c3VibGVkX2luZm9baV0uaW50ZW5zaXR5KTsKIAoKLS0gCjIu
NTUuMAo=

--=-f5UhV9LWrKXZm+zkhrLO--
