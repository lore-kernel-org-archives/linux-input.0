Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720177;
	b=QHW/BQTVJnOpvK6+iJYyKSKA0aKcaFTUfgBrL4XmAcfQipVoviCG9aSGSGg7S4YGHwma
	 nbtDg6xjU3ZYQFhJ2xqBRpbEeR6xLj1UYI6iogwe47UW71RScK194pebWvmQjNOvi9wcv
	 Y7YLJNgymehmzVwW1FUYgQdtqJZo8b9e00mO+BOlU4ZzgXhihDR6HNq7+/l8NEbZMMkLg
	 RbYRNI8xIyN+XgFQRmyfp+KhUFWyhM35y1j6U7hh81gm/o7T8xUMwWDYzmfg0SBlrtKTT
	 YVm1QevgSOJk9GC6BmJ2JmtAicvzDXusK3TijeP4tg4vlKVQ3bbdMdTuSIhxB9WlxKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
	b=FgybPyPUIWm8ZBW+K0NJiz0i09UEDJRc0mkTQgrjgNUS0LNGP/BVvEzGfrLgxE7P8qqu
	 n+JQ/gOGf8LYrblB1Vk7v9rnCPxZojweJgaPz1aFzxf2uH8l6FL+GKGjGgQi3YBDrrEQl
	 mVyiyKSzuXlP5rIFcuL62afwUhbBJ9dLk6DaqZQ1JiLDwYnG8GlVY39Qo/IfSfAsMIN6r
	 eKyXE2x5N8dEWLTGCMz1p/w+wr9Tc7pOeYKyd5JP+YI98YiBbRCjaoWuZDRmrblcBsDXN
	 cxu3RaitNe3rl4/qVGkD0ODt/7J9rPLiavpifadXf68iVtvDLy+oZwgB+k/+nhT1yaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XY1169xs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8653B606A32D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 08:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8653B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XY1169xs
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86156cf8a7eso493910a34.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 00:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720175; cv=none;
        d=google.com; s=arc-20260327;
        b=Ps/Q2FGhEBB/hxZHUi4geynCyuueMyCULgADzPk8UJJ9vALpTb7IY7UhgLtjsr+HDN
         ftlPoHF5KnBCEx2hkZAQGRlE1ZuAoWpL4C0VY7lSY/kaCLlDiAeRs1R81oRxjlNlZbOk
         HekJZk3vQK79Ni2x/OVXEOBbqTwAmuWNGScjOUY4rWWzmOvmS8tMEG/bGA7LxJr26oVb
         KWA1SKENakrnF4zkf2hrM+W3nFjkRwGgVxz+M8YyXyg/DUxY5B8/wxTAd2pwB2LUMj9Z
         YijZ9erPhxrD8UmYDMCQk3EItj9ascAqx4Udqqqv+HzXHjgj7QUgrMVYHTaOM6xywm+Z
         kZyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        fh=813AybEPaPBjxYCui47nkAW+RqgeTYGHpuwU4MryGbI=;
        b=i2RvxJzoOFXxDS9iXT3LFLluqSaPWd1LErfby/jdxS7ebIjzJVJD4hy+bzmzFgfQAF
         TjiNkvryLG1GTTZp4DpXtUrk+sn4l0/eVOXv5yrEvU/nNoAXVNViLB4Hs9n1dtFPDhrf
         XMwYFenm/lMFwxjAOgBR6kkhvGmUBCuZGUYP+Q6uAXqor9iwDWAUyXDHNWyX/dIQtggW
         NySIX/utiQ6Z8BjAjb3sUkfeh1xnjw5tEUUa5nNbL9IJikDV/sI47UzfvBv3AGsI3sjw
         pkUikokWhZNAzz8Za+Ap9NmT5LnNVClDdUR+610J3aeaDtDDbBlOZhx080+9sNPoNJjk
         MRmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720175; x=1797324975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        b=XY1169xs2aqhYGAsu2pOkGFFG66uCdL/UDE/2coFSkHmteu+j7PoYXLshJjpqKIt4L
         13Fa2NXL9BGRtAb4994hmasrJE41gBu+C96kcuf3zDrGU2p/rEIH3MKEzWwiUUep8xmz
         46dNODnViE2jQtIwMwIs/h4mNQq+I5GGXG3QEx3AkZ/FozN4ZpPOweBZRuROaJkknzEx
         L6TvKCcTujpOtqK7+q0sC3oTWsDOw5oWU2Rskot/1gy6+VXEOkayV3W8pfyyHz4hreee
         lzJ+1XlgJTSUSS8su71kRUxp4fXNpqg6NW82arMua0G/egdjhN/4jtDc2WX2Fisgta3C
         wJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720175; x=1797324975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        b=1JvQi7j+XeZHzFDGOcd3xI6r/2Tbam2MEXDbr++jviZaOG4NU3bOnowQa1yllQX2Gq
         5ymUeukNAozvSJN2BzQhF8vocyPGaoJel3dsG2xxV05kPmNINmixi1exwQqoJN2xWmhN
         gR7PFEcFH+A8yWC+1qRZZRYbPXKaS8TQceVByVqiQ3qvI4CDbI53HM/P5z+kyB4XZ4EZ
         YKMlBnaLs1rUD1c+qQxd8pf9+3sh+4GPJLiAPKnx3dzecPaMGxER1NfNXCBi5xWiq+i2
         XvbVmySSOqJSUJSjGUGei+/+6IRqBppcnKga7WdOuZGXM1Jw1KscgWRLanUBmxXdRAH6
         4+IA==
X-Gm-Message-State: APuU4Z8xYfVnSLMfI/rs82uZDrubuJaDipK9A7DeJU3CbwLuE1mbwntJ
	+RZLErJjWuPBotsEm14rAbDPOC37VLhfk6BrZmUaKAWJqRjYzYR6TeziTDwNeFhDriwTnvihtoa
	0KH9yAvdaZSxfPmXjAlu6PHk5dITDv/cPZkM1kPa5bzMB
X-Gm-Gg: AZFdTZfhGD2X7A+iHuQj9iKq3HAIpsGAm13IYY+538V/lgdlHQ40iisq88tkZLFZrqQ
	uP+1Qcne1GquHv2PHtTV7mi66z/yZeuvl4cJdzC3YpN+8+5eBs4PuPAtFUrquvNjad9b04ncoBK
	kUoh7CsjHv8kOTcYcyzGxBJs5cp2kDtiSH1pIYyfNtA6B5N86r+FQTfRpXgJ0CuXTUDPi9OQGyT
	MYCc49CiBhQxcbWhQ2w5ZA8iC2CffxHtjqCQD9whdVij5E6aR+BrpFW4FMNO+suarxtL6LSUt3K
	lrDkgkFIeUil+u96HjgVvWp7Q2c4e7cC46u1/+PlbPrgIRbepUIJsHQoG1njbAGp17UvFoJc0xZ
	w9XZDS92Fp0s5d+k4uSq1Lle8wzH/8oUx4J0nI+ckVM+visVD/FoY5xA8HMQoE0hiUkReJSJIwj
	mOkALkF28PETTeMb6VAG64ocg=
X-Received: by 2002:a05:6830:7199:b0:862:a5be:a6a4 with SMTP id
 46e09a7af769-8642a29de36mr1775900a34.13.1796720175424; Tue, 08 Dec 2026
 00:56:15 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027221301.296198-1-mikhail.v.gavrilov@gmail.com>
In-Reply-To: <20261027221301.296198-1-mikhail.v.gavrilov@gmail.com>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Tue, 8 Dec 2026 13:56:04 +0500
X-Gm-Features: Aa3M54pv4HrF6B-JOLBIIzNGMt8IUKs1aDXjLAmiVMBFpt7hss8IIQMkOcp8Hww
Message-ID: <CABXGCsOGUkQy5X_jk=8ee_fhhV6BVRt=SOSXhxThNxrm5g1HvQ@mail.gmail.com>
Subject: Re: [PATCH] HID: apple: Map Fn+Esc to SysRq
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 28, 2026 at 3:13=E2=80=AFAM Mikhail Gavrilov
<mikhail.v.gavrilov@gmail.com> wrote:
>
> Apple keyboards have no SysRq/Print Screen key, so nothing on them
> reports KEY_SYSRQ and the magic SysRq key cannot be used from them
> without a keymap change.
>
> The documented way for keyboards without SysRq is to remap another key
> to KEY_SYSRQ through the keymap (setkeycodes, EVIOCSKEYCODE, a udev
> hwdb entry). Compact Apple keyboards have no unused key for that, so
> the remap gives up a key. The free combinations are in the Fn layer,
> which the keymap cannot reach: it is indexed by scancode, and Fn does
> not change the scancode of the key pressed with it. Esc reports usage
> 0x70029 with and without Fn, so a keymap entry cannot tell Fn+Esc from
> Esc.
>
> hid-apple already implements the Fn layer and uses it to provide PC
> keys that Apple keyboards lack: Fn+Backspace is Delete, Fn+Enter is
> Insert, and Fn+arrow keys are Page Up, Page Down, Home and End. Add
> SysRq to it as Fn+Esc, in the table used by the Magic Keyboard 2021 and
> 2024 models. No table in hid-apple translates Esc, so today Fn+Esc is
> just a second Esc key.
>
> The new entry has no flags, so like Fn+Enter it is translated only
> while Fn is held, whether the top row defaults to media keys or to
> function keys. Fn+Esc then reports KEY_SYSRQ, and the magic SysRq key
> is Alt + Fn+Esc + command key.
>
> Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
> ---
> Tested on the internal keyboard of a MacBook Pro 16" (M1 Max) with the
> Fedora Asahi Remix 7.1.13 kernel, where hid-apple handles that keyboard
> with the same magic_keyboard_2021_and_2024_fn_keys table; the table is
> identical to the one in mainline. In evtest, Esc alone still reports
> KEY_ESC, and Fn+Esc reports KEY_SYSRQ on press and release, with the
> Esc scancode 0x70029. Alt + Fn+Esc + H prints the SysRq help to the
> kernel log. In mainline this table serves the Magic Keyboard 2021 and
> 2024 models over USB and Bluetooth; that path has not been tested on
> hardware.
>
> Background: this came up on linux-input in 2007 for an Apple USB
> keyboard. A configurable SysRq keycode was proposed, and the advice was
> to remap a key of that keyboard to KEY_SYSRQ instead, so that SysRq
> keeps working with other keyboards [1]; that keyboard had a spare F13.
> A generic alternative SysRq key was proposed again in 2021 and was not
> merged; the objection was to adding a new SysRq key regardless of the
> keyboard [2]. This patch leaves the sysrq code alone and makes the
> keyboard itself report KEY_SYSRQ, on a Fn combination that has no other
> function; Apple's list of macOS Fn shortcuts has none with Esc either
> [3].
>
> The same entry could also go into the other Apple tables for keyboards
> with a physical Esc, for example older Magic Keyboards and the T2
> MacBook Pro models with a dedicated Esc key. I kept this patch to the
> table I could test.
>
> If this is accepted, I will follow up with a line in
> Documentation/admin-guide/sysrq.rst describing the combination.
>
> [1] https://lore.kernel.org/linux-input/d120d5000707160541k64c40d0dgf6612=
26806fd98c8@mail.gmail.com/
> [2] https://lore.kernel.org/lkml/YYUxNaDG0DquQvke@kroah.com/T/
> [3] https://support.apple.com/en-us/102650
>
>  drivers/hid/hid-apple.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/hid/hid-apple.c b/drivers/hid/hid-apple.c
> index 5b32fb8c77f3..b37964451a43 100644
> --- a/drivers/hid/hid-apple.c
> +++ b/drivers/hid/hid-apple.c
> @@ -173,6 +173,7 @@ static const struct apple_key_translation magic_keybo=
ard_2015_fn_keys[] =3D {
>  static const struct apple_key_translation magic_keyboard_2021_and_2024_f=
n_keys[] =3D {
>         { KEY_BACKSPACE, KEY_DELETE },
>         { KEY_ENTER,    KEY_INSERT },
> +       { KEY_ESC,      KEY_SYSRQ },
>         { KEY_F1,       KEY_BRIGHTNESSDOWN, APPLE_FLAG_FKEY },
>         { KEY_F2,       KEY_BRIGHTNESSUP,   APPLE_FLAG_FKEY },
>         { KEY_F3,       KEY_SCALE,          APPLE_FLAG_FKEY },
> --
> 2.56.0
>

Hi Jiri, Benjamin,

Gentle ping on this one. Apple keyboards have no SysRq key, so using
the magic SysRq key on them means giving up another key; the patch
adds it as Fn+Esc, which today is just a second Esc. Is there
anything you would like me to change?

--=20
Thanks,
Mikhail.
