Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796524332;
	b=ebMkiiJ7ZWHtaOV+7V0FqG3I3ON/ZwzLEheHPTdYvuVHzN6ULS29GAVGutkj1vas5ahg
	 n24YNWtk82Y//WenE+C5SvYzdpOTFeQoacWb2WCZAm/guO0994dvooH2cTltuU+WGqyWj
	 8Fgfk0eevo+9L6vLMGVoD9Y9S/dsfIAVGvuQEHrUwGDjP4X9vBEtt0r31gFNS0yWV5wyw
	 o/ongpGQ6Q4TTQ86oxXUTLz4yMc+gMd7s6Ysx4S0Ls0RQN+ghyQC1V56aKwlqYclFXhCQ
	 zDksSMobSnVwb7gGr68Mjs9E9vswNyZ1W1d4rhADrVSPHVMMoTelBZ9G0iyzFT64lnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=8bEk/ESEwnKcv1C0kzxSGS+n3Ow5iwqYiG/Nd3PzHWQ=;
	b=3yVt2KTY9cr+6KARO+AG02D9e80BGz6VFEd0AaTYKVMkFbjJ5+L2OPjzBSD3gja3HLyF
	 38PpQggP82EpSr1Ou0GS54Ka+MWemptbtlI32Aco0Ryw37CR8uLhlW7gDiOx99i9efo8t
	 cvxxUmyVninWw9rOvkCPW7GeF82mpFyRjVERNH/8vPz0VZRAa2LRoQCer6V6S5gB29u6x
	 tOuEs14/lQbdd3Cy5u4I2PbrxCu8ElCZXCCohaPC7Eka8SjyN6BvLhzVQUYrLebSQiuii
	 Bc+wZivhIHE9iWTpQigJ7PfdCbn0qaqe/C2gwSIdz89cM/srMrle73izlRMIE8UICxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lkra4xa5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8EC606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 02:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lkra4xa5
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2322135a12.3
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 18:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796524331; cv=none;
        d=google.com; s=arc-20260327;
        b=ZBvqzEpiY6qc2fBFPo5+XNZqtIwmSqpFVMoNRh3ATBEbolXVrRxUnQnElOZ/PAi7DG
         fiHOgiBa6SdGTeIgUM68m5yEI7lPhfYOngE5MdmrGjfREFq33rbD+mZCxEdgEhzPch2O
         WR2ZoUlFG/mVMoRW3XTDWvlKGlXBV2mR2YOVjJNxIM1ThZTAstrFRQWvBVX/YZhaj9sW
         Hk2XDk2DNl/xZ9BXYv3I82yDazdWjcZqIALK+r9L3gwRzEdbpchCRMA75HqDd47KXLPH
         zYtvj29Jn3zRIZiAIW697ntqRxKtnPAS7Do6w6mfecBt8dMvDIq0oCBRk9lBKvYPorjK
         vA2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=8bEk/ESEwnKcv1C0kzxSGS+n3Ow5iwqYiG/Nd3PzHWQ=;
        fh=QBRj4p4k3geAuvF2WSiVLGKXZmHqCuQAf/1wieg5t1c=;
        b=bnjDVUeXNapNfaaXxZvCfwADPig6ZVJkNhhFplwHel14RML+fvNDY5/ODqG5TBGPNK
         PjQCbEb1WUwjBMPxrhbifX2Y+WFKThZm2gTqRz1VPVqg3XMNPRfwkVc5MNBFd2doihhh
         PaFcXFlwF+FxXNG2E8GT2yzxbj7B7sY02CUB9XKXSiWL6Kz+B0rPMSsd6gMq7NqFv6+/
         HnSfBBuRcdC9zBo6ifyYCprkwzwMHaHJYkVfKsMilFX4uyfXmzVo1W2kJkJ6nd+/K6up
         d6F2QrdfKWdXS7vKhpx0pzvOxDRLKFQRwRqomTsmZEhiY2OWJJn8usCG1wOhQvh7TGIb
         8yPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524331; x=1797129131; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bEk/ESEwnKcv1C0kzxSGS+n3Ow5iwqYiG/Nd3PzHWQ=;
        b=Lkra4xa5vEnwoOBCnFBSCNKV0CnLhOI0ygRQ9XZmq6Dycn1ruEdltCutq7AjxugkSQ
         U27DNByJ3dpk29E/ixVwllXvoQ70mU9WUWWLFfedBQ15IOS/DFHjoX8PiM1WKxaTUT9y
         GCFctyyNXSDvsvFPnoyfijVXOHyIOvOOENdWapN+NtbgyWynPa3X/6wgpptXneplz2eZ
         Eo3a5PGWgoO7QfOGehywZHkSUhwxCQ69GjJ8DO3sALuD6uWw5K1n3Ahfa+lgkhsCoMAI
         y+rsyrsGavGX680mukOk1LsbqUiqNGwH6XPc74iRFvLckHKdl+KkKeSQRDLXryP1ITW9
         nOcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524331; x=1797129131;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8bEk/ESEwnKcv1C0kzxSGS+n3Ow5iwqYiG/Nd3PzHWQ=;
        b=wEKS+nC+hM8HqoCdgcseZMX34MI2kfmR+zWQ+DaHxbFw6PjVTNOm/LOR1/LJkAnoqq
         mgYp8wKz3y0khaUtXPPbhZAFpoILgrc8BT2Hw41uedWtJWsDmHRS7sCNnSMYTs35s26f
         nXJdNRqJjjQT11/cMSH2qmFWzVQPEOFaoG1tnVXgEJvA4GyMQApW3SDsZtrOtjNziDoi
         jHXx5e5DXu2TOewd+X10RtFTNBvsaha/Z/mKQ4wqXX3ZFhO598okAuF6TZd4nuC8JSfO
         cx7RRO8EPQboJU7jYo1F6kp7LsuCGZlwsmU8yUw7z3+n7F+VMUcD06FdhcmT5HuzoL9f
         BdTw==
X-Gm-Message-State: AB4q+uHiN6GkrDj6Ii5rGEVK/l/cbc47L2dXEWxLMSwaw9uQYg/2fwy8
	GWDYAucJvejvnVKojOZp8OYYrxm4Crl4Qow5OKjxiPsTEcJbMDWTnwAInCrKhpvvxR5PSA1+771
	ExCg+t8Pl0Wfhw4xObOGbTwRPYij48fySvp1L
X-Gm-Gg: AZFdTZe8B7c7n+iPP4/piAk+Qj8EtltOJgn3BflYFLDth6O+TYyghsd1+a87OsyLVbk
	JUwNTRDbadvQxy916y+xASOw/9IRbqNnufy021KkvJwi1MUxDlChUT4m1+vdfUVogpc4eHoFnD/
	UwTYJ+ZfXxxnXa27opXuPn1eBrqN6yJb8Cx6CFiv58e2gpP1QC4/Gf+SsYUARaAtmudZJ6T52Ql
	UQojppED/A2Ama0K6SuXNQbdyGYLcAXSvABg5vWCiLBwSEroCltR1u87LlRcfnWFPauPMKCG1Xg
	AqONmLeBSZo8h+USTgRs4aX5RG1jZd9E7469nBvLowdUu07Q1doLMEm/yP7U4cZRJfQQokqaHF+
	WgTyE1QWyZJWWYYEXPQeGCShxiH7y8nsqKJfsLBDRXl2Plr3/5tUCYK6j2Q==
X-Received: by 2002:a05:6402:5109:b0:6bb:a495:426b with SMTP id
 4fb4d7f45d1cf-6bcc1642182mr4001337a12.20.1796524330557; Sat, 05 Dec 2026
 18:32:10 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAK1+2araPO8R43RyiXiM6iPKMyXThzn1HuZOJ4tWgPayiMevWg@mail.gmail.com>
In-Reply-To: <CAK1+2araPO8R43RyiXiM6iPKMyXThzn1HuZOJ4tWgPayiMevWg@mail.gmail.com>
From: James Carthew <jcarthew@gmail.com>
Date: Sun, 6 Dec 2026 13:31:57 +1100
X-Gm-Features: Aa3M54rVDMT5SiHWCDq9BpDjAeddRnAsadI_GacM5AUzj6RcL7BcjOF3LiGK1FI
Message-ID: <CAK1+2arayKFgA0uEZtx=FvRE4otdLqCzETmd6iJNW2ho6sEX1w@mail.gmail.com>
Subject: Fwd: Sidewinder FF2 Force Feedback Negative Saturation issue
To: linux-input@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000008de3b40661edea3f"

--0000000000008de3b40661edea3f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

HID: pidff: negative saturation of condition effects is scaled as
signed, so values above 0x7FFF become near zero

Component: drivers/hid/usbhid/hid-pidff.c, pidff_set_condition_report()

Description:
In struct ff_condition_effect, left_saturation and right_saturation
are both __u16 (0=E2=80=930xFFFF). pidff_set_condition_report() handles the=
m
differently:

pidff_set(&pidff->set_condition[PID_POS_SATURATION],
          effect->u.condition[i].right_saturation);          /* u16: correc=
t */
...
if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
        pidff_set_signed(&pidff->set_condition[PID_NEG_SATURATION],
                         effect->u.condition[i].left_saturation);   /*
takes s16 */

pidff_set_signed() takes an s16, so any left_saturation above 0x7FFF
wraps to a negative number. For example, 0xFFFF becomes =E2=88=921. The res=
ult
is then scaled to the HID field:
- If the field's logical_minimum >=3D 0, =E2=88=921 becomes pidff_rescale(1=
,
32768, field), which is about logical_minimum, roughly 0.
- If the field's logical_minimum < 0, it becomes
pidff_rescale_signed(-1, field), which is also about 0.

Any negative saturation above 50% is wrong, and full saturation is the
worst case: it is sent to the device as roughly zero. The positive
side is sent correctly. Every condition effect (spring, damper,
friction, inertia) loses its force on the negative side.

Impact / how it shows up:
- Spring and damper effects work in one direction of travel only, and
are weak or absent in the other.
- Reproduced with a Microsoft SideWinder Force Feedback 2 under Wine
11.13 on kernel 7.3.4. A DirectInput GUID_Damper and GUID_Spring with
dwPositiveSaturation =3D dwNegativeSaturation =3D 10000 and equal
coefficients produced resistance on only half the axis.
- Wine reaches the kernel as follows:
  a. Wine's virtual PID device declares saturation as logical 0=E2=80=930xF=
FFF.
  b. Wine's evdev backend (dlls/winebus.sys/bus_udev.c) copies the
values straight into ff_condition_effect, so full saturation arrives
as 0xFFFF.
  c. Wine's own fallback for conditions without parameters sets
left_saturation =3D 65535, which hits the same bug.
- This is not specific to Wine. Any evdev client that sets
left_saturation > 0x7FFF is affected, and 0xFFFF is the natural "full"
value.

Also confirmed via a test application which bypasses WINE see attached
pidff_set_test.c file.

Steps to reproduce (plain evdev, no Wine):
1. Upload an FF_DAMPER or FF_SPRING effect with left_coeff =3D
right_coeff =3D 0x7FFF and left_saturation =3D right_saturation =3D 0xFFFF.
2. Play the effect.
3. Move the stick through its full range on that axis. Force is felt
in one direction or on one side of centre only.
4. Repeat with left_saturation =3D 0x7FFF. Both sides now behave the same.

Expected: negative saturation is scaled the same way as positive
saturation (unsigned 0=E2=80=930xFFFF across the field's logical range).

Suggested fix:
                if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATIO=
N))
-
pidff_set_signed(&pidff->set_condition[PID_NEG_SATURATION],
-                                       effect->u.condition[i].left_saturat=
ion);
+                       pidff_set(&pidff->set_condition[PID_NEG_SATURATION]=
,
+                                 effect->u.condition[i].left_saturation);

Workaround (userspace): keep left_saturation <=3D 0x7FFF. That value
goes through the signed path and still maps to about full scale.

---
Device ID: Bus 001 Device 023: ID 045e:001b Microsoft Corp. SideWinder
Force Feedback 2 Joystick

Test Application attached pidff_set_test.c

--0000000000008de3b40661edea3f
Content-Type: text/x-c-code; charset="US-ASCII"; name="pidff_sat_test.c"
Content-Disposition: attachment; filename="pidff_sat_test.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mxb80w3o0>
X-Attachment-Id: f_mxb80w3o0

LyoKICogcGlkZmZfc2F0X3Rlc3Q6IHNob3cgdGhlIGhpZC1waWRmZiBuZWdhdGl2ZS1zYXR1cmF0
aW9uIGJ1ZyBkaXJlY3RseSB0aHJvdWdoIGV2ZGV2LCB3aXRoIG5vIFdpbmUuCiAqCiAqIHBpZGZm
X3NldF9jb25kaXRpb25fcmVwb3J0KCkgc2VuZHMgZmZfY29uZGl0aW9uX2VmZmVjdC5sZWZ0X3Nh
dHVyYXRpb24gKHUxNiwgMC4uMHhGRkZGKSB0aHJvdWdoCiAqIHBpZGZmX3NldF9zaWduZWQoczE2
KS4gQW55IHZhbHVlIGFib3ZlIDB4N0ZGRiB3cmFwcyBuZWdhdGl2ZSBhbmQgcmVhY2hlcyB0aGUg
ZGV2aWNlIGFzIGFib3V0IDAsCiAqIHNvIHRoZSBuZWdhdGl2ZSBoYWxmIG9mIGV2ZXJ5IHNwcmlu
Zy9kYW1wZXIvZnJpY3Rpb24vaW5lcnRpYSBlZmZlY3QgbG9zZXMgaXRzIGZvcmNlLgogKiByaWdo
dF9zYXR1cmF0aW9uIGdvZXMgdGhyb3VnaCBwaWRmZl9zZXQoKSBhbmQgaXMgY29ycmVjdC4KICoK
ICogVGhlIHRlc3QgcGxheXMgdGhlIHNhbWUgZWZmZWN0IHdpdGggZGlmZmVyZW50IHNhdHVyYXRp
b25zLCBvbmUgYWZ0ZXIgYW5vdGhlcjoKICogICAxLiBzcHJpbmcsIGJvdGggc2F0dXJhdGlvbnMg
MHhGRkZGICAgICAgIC0+IGJ1ZzogY2VudHJpbmcgZm9yY2Ugb24gb25lIHNpZGUgb25seQogKiAg
IDIuIHNwcmluZywgbGVmdCAweDdGRkYsIHJpZ2h0IDB4RkZGRiAgICAgLT4gd29ya2Fyb3VuZDog
ZXZlbiBvbiBib3RoIHNpZGVzCiAqICAgMy4gZGFtcGVyLCBib3RoIHNhdHVyYXRpb25zIDB4RkZG
RiAgICAgICAtPiBidWc6IHJlc2lzdGFuY2UgaW4gb25lIGRpcmVjdGlvbiBvbmx5CiAqICAgNC4g
ZGFtcGVyLCBsZWZ0IDB4N0ZGRiwgcmlnaHQgMHhGRkZGICAgICAtPiB3b3JrYXJvdW5kOiBldmVu
IGluIGJvdGggZGlyZWN0aW9ucwogKiBXaGlsZSBlYWNoIG9uZSBydW5zIGl0IHNob3dzIHRoZSBz
dGljayBwb3NpdGlvbi4gUHJlc3MgRW50ZXIgZm9yIHRoZSBuZXh0IHRlc3QsIHEgdG8gcXVpdC4K
ICoKICogQnVpbGQ6IGNjIC1PMiAtV2FsbCAtbyBwaWRmZl9zYXRfdGVzdCBwaWRmZl9zYXRfdGVz
dC5jCiAqIFJ1bjogICAuL3BpZGZmX3NhdF90ZXN0IFsvZGV2L2lucHV0L2V2ZW50Tl0gICAoZGVm
YXVsdDogZmlyc3QgZGV2aWNlIHdpdGggRkZfU1BSSU5HL0ZGX0RBTVBFUikKICogTmVlZHMgd3Jp
dGUgYWNjZXNzIHRvIHRoZSBldmVudCBkZXZpY2UgKHRoZSAiaW5wdXQiIGdyb3VwIG9yIGEgdWFj
Y2VzcyB1ZGV2IHJ1bGUpLgogKiBDbG9zZSB0aGUgZ2FtZSwgYW5kIGFueXRoaW5nIGVsc2UgdXNp
bmcgdGhlIHN0aWNrJ3MgZm9yY2UgZmVlZGJhY2ssIGZpcnN0LgogKi8KI2RlZmluZSBfR05VX1NP
VVJDRQojaW5jbHVkZSA8ZGlyZW50Lmg+CiNpbmNsdWRlIDxlcnJuby5oPgojaW5jbHVkZSA8ZmNu
dGwuaD4KI2luY2x1ZGUgPGxpbnV4L2lucHV0Lmg+CiNpbmNsdWRlIDxwb2xsLmg+CiNpbmNsdWRl
IDxzaWduYWwuaD4KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4KI2luY2x1
ZGUgPHN0cmluZy5oPgojaW5jbHVkZSA8dGVybWlvcy5oPgojaW5jbHVkZSA8dW5pc3RkLmg+Cgoj
ZGVmaW5lIEJJVFNfUEVSX0xPTkcgKDggKiBzaXplb2YobG9uZykpCiNkZWZpbmUgTkxPTkdTKHgp
ICgoKHgpICsgQklUU19QRVJfTE9ORyAtIDEpIC8gQklUU19QRVJfTE9ORykKI2RlZmluZSBURVNU
X0JJVChiLCBhKSAoKChhKVsoYikgLyBCSVRTX1BFUl9MT05HXSA+PiAoKGIpICUgQklUU19QRVJf
TE9ORykpICYgMSkKCnN0YXRpYyBpbnQgZmQgPSAtMTsKc3RhdGljIGludCBlZmZlY3RfaWQgPSAt
MTsKc3RhdGljIHN0cnVjdCB0ZXJtaW9zIHNhdmVkX3RpbzsKc3RhdGljIGludCB0aW9fc2F2ZWQ7
CgpzdGF0aWMgdm9pZCByZXN0b3JlX3R0eSh2b2lkKQp7CiAgICBpZiAodGlvX3NhdmVkKSB0Y3Nl
dGF0dHIoU1RESU5fRklMRU5PLCBUQ1NBTk9XLCAmc2F2ZWRfdGlvKTsKfQoKc3RhdGljIHZvaWQg
c3RvcF9lZmZlY3Qodm9pZCkKewogICAgaWYgKGZkID49IDAgJiYgZWZmZWN0X2lkID49IDApIHsK
ICAgICAgICBzdHJ1Y3QgaW5wdXRfZXZlbnQgZXYgPSB7IC50eXBlID0gRVZfRkYsIC5jb2RlID0g
ZWZmZWN0X2lkLCAudmFsdWUgPSAwIH07CiAgICAgICAgaWYgKHdyaXRlKGZkLCAmZXYsIHNpemVv
ZiBldikgPCAwKSB7IC8qIGlnbm9yZSAqLyB9CiAgICAgICAgaW9jdGwoZmQsIEVWSU9DUk1GRiwg
ZWZmZWN0X2lkKTsKICAgICAgICBlZmZlY3RfaWQgPSAtMTsKICAgIH0KfQoKc3RhdGljIHZvaWQg
b25fc2lnbmFsKGludCBzaWcpCnsKICAgICh2b2lkKXNpZzsKICAgIHN0b3BfZWZmZWN0KCk7CiAg
ICByZXN0b3JlX3R0eSgpOwogICAgX2V4aXQoMSk7Cn0KCnN0YXRpYyBpbnQgaGFzX2NvbmRpdGlv
bnMoaW50IGYsIGNoYXIgKm5hbWUsIHNpemVfdCBuKQp7CiAgICB1bnNpZ25lZCBsb25nIGZmW05M
T05HUyhGRl9DTlQpXSA9IHsgMCB9OwogICAgaWYgKGlvY3RsKGYsIEVWSU9DR0JJVChFVl9GRiwg
c2l6ZW9mIGZmKSwgZmYpIDwgMCkgcmV0dXJuIDA7CiAgICBpZiAoIVRFU1RfQklUKEZGX1NQUklO
RywgZmYpIHx8ICFURVNUX0JJVChGRl9EQU1QRVIsIGZmKSkgcmV0dXJuIDA7CiAgICBpZiAoaW9j
dGwoZiwgRVZJT0NHTkFNRShuKSwgbmFtZSkgPCAwKSBzbnByaW50ZihuYW1lLCBuLCAiPyIpOwog
ICAgcmV0dXJuIDE7Cn0KCnN0YXRpYyBpbnQgb3Blbl9kZXZpY2UoY29uc3QgY2hhciAqcGF0aCwg
Y2hhciAqbmFtZSwgc2l6ZV90IG4pCnsKICAgIGlmIChwYXRoKSB7CiAgICAgICAgaW50IGYgPSBv
cGVuKHBhdGgsIE9fUkRXUiB8IE9fTk9OQkxPQ0spOwogICAgICAgIGlmIChmIDwgMCkgeyBmcHJp
bnRmKHN0ZGVyciwgIiVzOiAlc1xuIiwgcGF0aCwgc3RyZXJyb3IoZXJybm8pKTsgcmV0dXJuIC0x
OyB9CiAgICAgICAgaWYgKCFoYXNfY29uZGl0aW9ucyhmLCBuYW1lLCBuKSkgewogICAgICAgICAg
ICBmcHJpbnRmKHN0ZGVyciwgIiVzOiBubyBGRl9TUFJJTkcvRkZfREFNUEVSIHN1cHBvcnRcbiIs
IHBhdGgpOwogICAgICAgICAgICBjbG9zZShmKTsKICAgICAgICAgICAgcmV0dXJuIC0xOwogICAg
ICAgIH0KICAgICAgICBwcmludGYoImRldmljZTogJXMgKCVzKVxuIiwgcGF0aCwgbmFtZSk7CiAg
ICAgICAgcmV0dXJuIGY7CiAgICB9CiAgICBESVIgKmQgPSBvcGVuZGlyKCIvZGV2L2lucHV0Iik7
CiAgICBpZiAoIWQpIHsgcGVycm9yKCIvZGV2L2lucHV0Iik7IHJldHVybiAtMTsgfQogICAgc3Ry
dWN0IGRpcmVudCAqZTsKICAgIGludCBmb3VuZCA9IC0xLCBkZW5pZWQgPSAwOwogICAgY2hhciBi
ZXN0WzMwMF0gPSAiIjsKICAgIGludCBiZXN0X251bSA9IDEgPDwgMzA7CiAgICB3aGlsZSAoKGUg
PSByZWFkZGlyKGQpKSkgewogICAgICAgIGludCBudW07CiAgICAgICAgaWYgKHNzY2FuZihlLT5k
X25hbWUsICJldmVudCVkIiwgJm51bSkgIT0gMSkgY29udGludWU7CiAgICAgICAgY2hhciBwWzMw
MF07CiAgICAgICAgc25wcmludGYocCwgc2l6ZW9mIHAsICIvZGV2L2lucHV0LyVzIiwgZS0+ZF9u
YW1lKTsKICAgICAgICBpbnQgZiA9IG9wZW4ocCwgT19SRFdSIHwgT19OT05CTE9DSyk7CiAgICAg
ICAgaWYgKGYgPCAwKSB7IGlmIChlcnJubyA9PSBFQUNDRVMpIGRlbmllZCsrOyBjb250aW51ZTsg
fQogICAgICAgIGNoYXIgbm1bMjU2XTsKICAgICAgICBpZiAoaGFzX2NvbmRpdGlvbnMoZiwgbm0s
IHNpemVvZiBubSkgJiYgbnVtIDwgYmVzdF9udW0pIHsKICAgICAgICAgICAgYmVzdF9udW0gPSBu
dW07CiAgICAgICAgICAgIHNucHJpbnRmKGJlc3QsIHNpemVvZiBiZXN0LCAiJXMiLCBwKTsKICAg
ICAgICB9CiAgICAgICAgY2xvc2UoZik7CiAgICB9CiAgICBjbG9zZWRpcihkKTsKICAgIGlmIChi
ZXN0WzBdKSB7CiAgICAgICAgZm91bmQgPSBvcGVuKGJlc3QsIE9fUkRXUiB8IE9fTk9OQkxPQ0sp
OwogICAgICAgIGhhc19jb25kaXRpb25zKGZvdW5kLCBuYW1lLCBuKTsKICAgICAgICBwcmludGYo
ImRldmljZTogJXMgKCVzKVxuIiwgYmVzdCwgbmFtZSk7CiAgICB9IGVsc2UgewogICAgICAgIGZw
cmludGYoc3RkZXJyLCAibm8gZm9yY2UgZmVlZGJhY2sgZGV2aWNlIHdpdGggc3ByaW5nL2RhbXBl
ciBmb3VuZCVzXG4iLAogICAgICAgICAgICAgICAgZGVuaWVkID8gIiAoc29tZSBldmVudCBkZXZp
Y2VzIHdlcmUgbm90IHdyaXRhYmxlOiBhcmUgeW91IGluIHRoZSAnaW5wdXQnIGdyb3VwPykiIDog
IiIpOwogICAgfQogICAgcmV0dXJuIGZvdW5kOwp9CgpzdGF0aWMgdm9pZCBzZXRfZmZfdmFsdWUo
aW50IGNvZGUsIGludCB2YWx1ZSkKewogICAgc3RydWN0IGlucHV0X2V2ZW50IGV2ID0geyAudHlw
ZSA9IEVWX0ZGLCAuY29kZSA9IGNvZGUsIC52YWx1ZSA9IHZhbHVlIH07CiAgICBpZiAod3JpdGUo
ZmQsICZldiwgc2l6ZW9mIGV2KSA8IDApIHBlcnJvcigic2V0IEZGIGdhaW4vYXV0b2NlbnRlciIp
Owp9CgpzdGF0aWMgaW50IHBsYXkoaW50IHR5cGUsIHVuc2lnbmVkIGxlZnRfc2F0LCB1bnNpZ25l
ZCByaWdodF9zYXQpCnsKICAgIHN0b3BfZWZmZWN0KCk7CiAgICBzdHJ1Y3QgZmZfZWZmZWN0IGVm
ZjsKICAgIG1lbXNldCgmZWZmLCAwLCBzaXplb2YgZWZmKTsKICAgIGVmZi50eXBlID0gdHlwZTsK
ICAgIGVmZi5pZCA9IC0xOwogICAgZWZmLnJlcGxheS5sZW5ndGggPSAwOyAgIC8qIGluZmluaXRl
ICovCiAgICBmb3IgKGludCBpID0gMDsgaSA8IDI7IGkrKykgeyAgIC8qIFswXSA9IFggYXhpcywg
WzFdID0gWSBheGlzICovCiAgICAgICAgZWZmLnUuY29uZGl0aW9uW2ldLnJpZ2h0X3NhdHVyYXRp
b24gPSByaWdodF9zYXQ7CiAgICAgICAgZWZmLnUuY29uZGl0aW9uW2ldLmxlZnRfc2F0dXJhdGlv
biA9IGxlZnRfc2F0OwogICAgICAgIGVmZi51LmNvbmRpdGlvbltpXS5yaWdodF9jb2VmZiA9IDB4
N0ZGRjsKICAgICAgICBlZmYudS5jb25kaXRpb25baV0ubGVmdF9jb2VmZiA9IDB4N0ZGRjsKICAg
ICAgICBlZmYudS5jb25kaXRpb25baV0uZGVhZGJhbmQgPSAwOwogICAgICAgIGVmZi51LmNvbmRp
dGlvbltpXS5jZW50ZXIgPSAwOwogICAgfQogICAgaWYgKGlvY3RsKGZkLCBFVklPQ1NGRiwgJmVm
ZikgPCAwKSB7IHBlcnJvcigidXBsb2FkIGVmZmVjdCAoRVZJT0NTRkYpIik7IHJldHVybiAtMTsg
fQogICAgZWZmZWN0X2lkID0gZWZmLmlkOwogICAgc3RydWN0IGlucHV0X2V2ZW50IGV2ID0geyAu
dHlwZSA9IEVWX0ZGLCAuY29kZSA9IGVmZmVjdF9pZCwgLnZhbHVlID0gMSB9OwogICAgaWYgKHdy
aXRlKGZkLCAmZXYsIHNpemVvZiBldikgPCAwKSB7IHBlcnJvcigicGxheSBlZmZlY3QiKTsgcmV0
dXJuIC0xOyB9CiAgICByZXR1cm4gMDsKfQoKc3RhdGljIHN0cnVjdCBpbnB1dF9hYnNpbmZvIGF4
LCBheTsKCnN0YXRpYyBkb3VibGUgbm9ybShpbnQgdiwgY29uc3Qgc3RydWN0IGlucHV0X2Fic2lu
Zm8gKmEpCnsKICAgIGlmIChhLT5tYXhpbXVtID09IGEtPm1pbmltdW0pIHJldHVybiAwOwogICAg
cmV0dXJuIDIuMCAqICh2IC0gYS0+bWluaW11bSkgLyAoZG91YmxlKShhLT5tYXhpbXVtIC0gYS0+
bWluaW11bSkgLSAxLjA7Cn0KCnN0YXRpYyB2b2lkIGJhcihjaGFyICpvdXQsIGRvdWJsZSB2KSAg
IC8qIC0xLi4xIC0+IDIxLWNoYXIgYmFyICovCnsKICAgIGludCBwb3MgPSAoaW50KSgodiArIDEu
MCkgKiAxMC4wICsgMC41KTsKICAgIGlmIChwb3MgPCAwKSBwb3MgPSAwOwogICAgaWYgKHBvcyA+
IDIwKSBwb3MgPSAyMDsKICAgIGZvciAoaW50IGkgPSAwOyBpIDwgMjE7IGkrKykgb3V0W2ldID0g
aSA9PSBwb3MgPyAnIycgOiBpID09IDEwID8gJ3wnIDogJy0nOwogICAgb3V0WzIxXSA9IDA7Cn0K
Ci8qIFNob3cgdGhlIHN0aWNrIHBvc2l0aW9uIHVudGlsIEVudGVyIChyZXR1cm5zIDApIG9yIHEg
KHJldHVybnMgMSkuICovCnN0YXRpYyBpbnQgcnVuX3VudGlsX2tleSh2b2lkKQp7CiAgICBpbnQg
eCA9IGF4LnZhbHVlLCB5ID0gYXkudmFsdWU7CiAgICBkb3VibGUgbWlueCA9IDAsIG1heHggPSAw
LCBtaW55ID0gMCwgbWF4eSA9IDA7CiAgICBmb3IgKDs7KSB7CiAgICAgICAgc3RydWN0IHBvbGxm
ZCBwWzJdID0geyB7IFNURElOX0ZJTEVOTywgUE9MTElOLCAwIH0sIHsgZmQsIFBPTExJTiwgMCB9
IH07CiAgICAgICAgaWYgKHBvbGwocCwgMiwgMTAwKSA8IDAgJiYgZXJybm8gIT0gRUlOVFIpIHJl
dHVybiAxOwogICAgICAgIGlmIChwWzBdLnJldmVudHMgJiBQT0xMSU4pIHsKICAgICAgICAgICAg
Y2hhciBjOwogICAgICAgICAgICBzc2l6ZV90IHIgPSByZWFkKFNURElOX0ZJTEVOTywgJmMsIDEp
OwogICAgICAgICAgICBpZiAociA9PSAwKSByZXR1cm4gMTsgICAvKiBzdGRpbiBjbG9zZWQgKi8K
ICAgICAgICAgICAgaWYgKHIgPT0gMSkgewogICAgICAgICAgICAgICAgaWYgKGMgPT0gJ3EnIHx8
IGMgPT0gJ1EnKSByZXR1cm4gMTsKICAgICAgICAgICAgICAgIGlmIChjID09ICdcbicgfHwgYyA9
PSAnXHInIHx8IGMgPT0gJyAnKSB7IHByaW50ZigiXG4iKTsgcmV0dXJuIDA7IH0KICAgICAgICAg
ICAgfQogICAgICAgIH0KICAgICAgICBpZiAocFsxXS5yZXZlbnRzICYgUE9MTElOKSB7CiAgICAg
ICAgICAgIHN0cnVjdCBpbnB1dF9ldmVudCBldjsKICAgICAgICAgICAgd2hpbGUgKHJlYWQoZmQs
ICZldiwgc2l6ZW9mIGV2KSA9PSBzaXplb2YgZXYpIHsKICAgICAgICAgICAgICAgIGlmIChldi50
eXBlICE9IEVWX0FCUykgY29udGludWU7CiAgICAgICAgICAgICAgICBpZiAoZXYuY29kZSA9PSBB
QlNfWCkgeCA9IGV2LnZhbHVlOwogICAgICAgICAgICAgICAgaWYgKGV2LmNvZGUgPT0gQUJTX1kp
IHkgPSBldi52YWx1ZTsKICAgICAgICAgICAgfQogICAgICAgIH0KICAgICAgICBkb3VibGUgbngg
PSBub3JtKHgsICZheCksIG55ID0gbm9ybSh5LCAmYXkpOwogICAgICAgIGlmIChueCA8IG1pbngp
IG1pbnggPSBueDsKICAgICAgICBpZiAobnggPiBtYXh4KSBtYXh4ID0gbng7CiAgICAgICAgaWYg
KG55IDwgbWlueSkgbWlueSA9IG55OwogICAgICAgIGlmIChueSA+IG1heHkpIG1heHkgPSBueTsK
ICAgICAgICBjaGFyIGJ4WzIyXSwgYnlbMjJdOwogICAgICAgIGJhcihieCwgbngpOwogICAgICAg
IGJhcihieSwgbnkpOwogICAgICAgIHByaW50ZigiXHIgIFggJXMgJSs1LjJmICAgWSAlcyAlKzUu
MmYgICAocmVhY2hlZCBYICUrLjJmLi4lKy4yZiwgWSAlKy4yZi4uJSsuMmYpICIsCiAgICAgICAg
ICAgICAgIGJ4LCBueCwgYnksIG55LCBtaW54LCBtYXh4LCBtaW55LCBtYXh5KTsKICAgICAgICBm
Zmx1c2goc3Rkb3V0KTsKICAgIH0KfQoKaW50IG1haW4oaW50IGFyZ2MsIGNoYXIgKiphcmd2KQp7
CiAgICBjaGFyIG5hbWVbMjU2XSA9ICIiOwogICAgZmQgPSBvcGVuX2RldmljZShhcmdjID4gMSA/
IGFyZ3ZbMV0gOiBOVUxMLCBuYW1lLCBzaXplb2YgbmFtZSk7CiAgICBpZiAoZmQgPCAwKSByZXR1
cm4gMTsKCiAgICBpZiAoaW9jdGwoZmQsIEVWSU9DR0FCUyhBQlNfWCksICZheCkgPCAwIHx8IGlv
Y3RsKGZkLCBFVklPQ0dBQlMoQUJTX1kpLCAmYXkpIDwgMCkgewogICAgICAgIHBlcnJvcigicmVh
ZCBYL1kgYXhpcyBpbmZvIik7CiAgICAgICAgcmV0dXJuIDE7CiAgICB9CiAgICBwcmludGYoImF4
ZXM6IFggJWQuLiVkLCBZICVkLi4lZCAoc2hvd24gYmVsb3cgYXMgLTEuLisxOyBsZWZ0L2Zvcndh
cmQgPSAtMSlcbiIsCiAgICAgICAgICAgYXgubWluaW11bSwgYXgubWF4aW11bSwgYXkubWluaW11
bSwgYXkubWF4aW11bSk7CgogICAgc2lnbmFsKFNJR0lOVCwgb25fc2lnbmFsKTsKICAgIHNpZ25h
bChTSUdURVJNLCBvbl9zaWduYWwpOwogICAgaWYgKHRjZ2V0YXR0cihTVERJTl9GSUxFTk8sICZz
YXZlZF90aW8pID09IDApIHsKICAgICAgICBzdHJ1Y3QgdGVybWlvcyB0ID0gc2F2ZWRfdGlvOwog
ICAgICAgIHQuY19sZmxhZyAmPSB+KElDQU5PTiB8IEVDSE8pOwogICAgICAgIHQuY19jY1tWTUlO
XSA9IDA7CiAgICAgICAgdC5jX2NjW1ZUSU1FXSA9IDA7CiAgICAgICAgdGNzZXRhdHRyKFNURElO
X0ZJTEVOTywgVENTQU5PVywgJnQpOwogICAgICAgIHRpb19zYXZlZCA9IDE7CiAgICB9CgogICAg
c2V0X2ZmX3ZhbHVlKEZGX0dBSU4sIDB4RkZGRik7CiAgICBzZXRfZmZfdmFsdWUoRkZfQVVUT0NF
TlRFUiwgMCk7ICAgLyogc28gdGhlIHN0aWNrJ3Mgb3duIGNlbnRyaW5nIHNwcmluZyBkb2Vzbid0
IGhpZGUgdGhlIHJlc3VsdCAqLwoKICAgIHN0YXRpYyBjb25zdCBzdHJ1Y3QgeyBpbnQgdHlwZTsg
dW5zaWduZWQgbGVmdCwgcmlnaHQ7IGNvbnN0IGNoYXIgKndoYXQsICpleHBlY3Q7IH0gdGVzdHNb
XSA9IHsKICAgICAgICB7IEZGX1NQUklORywgMHhGRkZGLCAweEZGRkYsICJTUFJJTkcsIGxlZnRf
c2F0dXJhdGlvbiAweEZGRkYsIHJpZ2h0X3NhdHVyYXRpb24gMHhGRkZGIiwKICAgICAgICAgICJC
VUc6IHB1bGwgaXQgdG8gZWFjaCBzaWRlOyB0aGUgc3RpY2sgaXMgb25seSBwdXNoZWQgYmFjayBm
cm9tIG9uZSBzaWRlIG9mIGNlbnRyZSIgfSwKICAgICAgICB7IEZGX1NQUklORywgMHg3RkZGLCAw
eEZGRkYsICJTUFJJTkcsIGxlZnRfc2F0dXJhdGlvbiAweDdGRkYsIHJpZ2h0X3NhdHVyYXRpb24g
MHhGRkZGIiwKICAgICAgICAgICJXT1JLQVJPVU5EOiB0aGUgc3RpY2sgc2hvdWxkIHB1c2ggYmFj
ayBlcXVhbGx5IGZyb20gYm90aCBzaWRlcyIgfSwKICAgICAgICB7IEZGX0RBTVBFUiwgMHhGRkZG
LCAweEZGRkYsICJEQU1QRVIsIGxlZnRfc2F0dXJhdGlvbiAweEZGRkYsIHJpZ2h0X3NhdHVyYXRp
b24gMHhGRkZGIiwKICAgICAgICAgICJCVUc6IG1vdmUgaXQgcXVpY2tseSBiYWNrIGFuZCBmb3J0
aDsgcmVzaXN0YW5jZSBpbiBvbmx5IG9uZSBkaXJlY3Rpb24gb3IgaGFsZiIgfSwKICAgICAgICB7
IEZGX0RBTVBFUiwgMHg3RkZGLCAweEZGRkYsICJEQU1QRVIsIGxlZnRfc2F0dXJhdGlvbiAweDdG
RkYsIHJpZ2h0X3NhdHVyYXRpb24gMHhGRkZGIiwKICAgICAgICAgICJXT1JLQVJPVU5EOiByZXNp
c3RhbmNlIHNob3VsZCBiZSBldmVuIGV2ZXJ5d2hlcmUiIH0sCiAgICB9OwogICAgcHJpbnRmKCJc
bkVhY2ggdGVzdCBydW5zIHVudGlsIHlvdSBwcmVzcyBFbnRlci4gcSBvciBDdHJsLUMgcXVpdHMu
XG4iKTsKICAgIGludCBuID0gc2l6ZW9mIHRlc3RzIC8gc2l6ZW9mIHRlc3RzWzBdOwogICAgZm9y
IChpbnQgaSA9IDA7IGkgPCBuOyBpKyspIHsKICAgICAgICBwcmludGYoIlxuWyVkLyVkXSAlc1xu
ICAgICAgJXNcbiIsIGkgKyAxLCBuLCB0ZXN0c1tpXS53aGF0LCB0ZXN0c1tpXS5leHBlY3QpOwog
ICAgICAgIGlmIChwbGF5KHRlc3RzW2ldLnR5cGUsIHRlc3RzW2ldLmxlZnQsIHRlc3RzW2ldLnJp
Z2h0KSA8IDApIGJyZWFrOwogICAgICAgIGlmIChydW5fdW50aWxfa2V5KCkpIGJyZWFrOwogICAg
fQogICAgc3RvcF9lZmZlY3QoKTsKICAgIHNldF9mZl92YWx1ZShGRl9BVVRPQ0VOVEVSLCAweEZG
RkYpOyAgIC8qIGdpdmUgdGhlIHN0aWNrIGl0cyBvd24gY2VudHJpbmcgYmFjayAqLwogICAgcmVz
dG9yZV90dHkoKTsKICAgIHByaW50ZigiXG5kb25lXG4iKTsKICAgIHJldHVybiAwOwp9Cg==
--0000000000008de3b40661edea3f--
