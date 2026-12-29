Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562819;
	b=ArFff+wnHtDesyUqOvUKMFJJkGwDnz4M3aD9VY3TyUpbdTVKhNeCOj8PWxvhyUPDEAaT
	 W0EEvtIBD+hWFrt7CgQsfMYFvpogyPo/t6dWx8TM4c259Cwdl3giVqsc+AnVkm27VM9DY
	 jQFSBPdqGUAo4yAuCVLxV1M94vsQgTPCWt71U8ZIN7kw554AojXfVnEsxKh1eQBE0vskY
	 Tk95b+ggC6UWVynFEXncI9pBfkEWftOWqlxtPXsepbMccS/Ck8cic3drXpbApAt/oovvJ
	 HD6iBFQTSzWPmRz45Ljagg57Kcv+Y84li7nwCXmhhmCfcPxpkHljaUiklt3RFEYe3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562819;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=M7eMKiY4s1Bvt2KXDlj7Uy323mABDGOgG96CNvvfJr4=;
	b=WeB8j/hFfDd1o2OmIglogPPgZKKTETfvXe/TtCjr5pCbqcsbwCgxGCNELG1GQgyMPt96
	 nmLsJonJHYm/saugnk0BpJjW3i+RSc4ZXX3US5VbMMD+QsTOG2ejcGoGbqrwnMgR88Nbr
	 tsREDoK5o0xdG2pZpc3JemoF9u7wzsjvkA2CVB3IInNI4CZ54uBCUQEmyqeY1NG2QrGfm
	 iXTTWQK/e+Oaw9tKcdarh3g0vP+bmClPQ0vEBcY3anG7sd5Douo6WBd9S2rCmyimDdaww
	 YreFKECIgpeE8oAxHFhS21Y+3b1u/67hGaOS45E4Bco9lrxyOx++j0HndLDmnqIfBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HtMeSVpj;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D761D606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 16:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D761D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HtMeSVpj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798562815; x=1798822015;
	bh=M7eMKiY4s1Bvt2KXDlj7Uy323mABDGOgG96CNvvfJr4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HtMeSVpj4UspULFNxZc+tgZyck2u9HjlOUPPUOfUikZlFO5m2+6gbVRkDrFL7CkQa
	 OkmMrTbPlbhXUKtlP7+MSL+fkLwOk8rNK5K7VwCuw1m3k/3dQCoSaGLxJWqW8xU2zp
	 RIAtFS9XzV53UG+o6wyQKbgZGUSVEQcLRELuMlbzYv4d0tk3k8F3+zUYWv/pPtgO74
	 ZSB9UC7sapw5Th7v1sjxkddCvSXdW4gAN8iP2pwrWxbXtOQX9rrXgXyA35zOB2u5pZ
	 klpiZCt07evywe0wwCm5LIOW99zftFEoK0j7RFre7LCImtJosHtS8ksYliera+xNJV
	 +kB+Ql+tjNv4g==
Date: Tue, 29 Dec 2026 16:46:50 +0000
To: sashiko-reviews@lists.linux.dev, linux-input@vger.kernel.org
From: Owen <the.coding.email@proton.me>
Cc: dmitry.torokhov@gmail.com
Subject: Re: [PATCH] HID: bpf: fix input mapping for Freaks and Geeks A11
Message-ID: <249d2148-36e2-4166-ba12-40839838358a@proton.me>
In-Reply-To: <sashiko-outbox-290652@kernel.org>
References: <20261228165945.27353-1-the.coding.email@proton.me> <sashiko-outbox-290652@kernel.org>
Feedback-ID: 244981582:user:proton
X-Pm-Message-ID: 9613fa95e66b48bbef4bc8755c937c055222f116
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

Thanks for the review.

I tested both X/Y mappings on the A11 in Steam=E2=80=99s controller test. W=
ith=20
the submitted |xpad|mapping, physical X and Y light up the expected=20
indicators. With the positional mapping (|BTN_WEST|for physical X and=20
|BTN_NORTH|for physical Y), Steam shows X as Y and Y as X.

I understand why the positional mapping matches the Linux gamepad=20
specification. I haven=E2=80=99t ruled out a saved Steam layout, so I plan =
to=20
keep the submitted mapping in v2 for now. Would you prefer that I use=20
the positional mapping for this device?

I=E2=80=99ll also cast |sizeof(original_rdesc)|to |__s32|in v2 so it matche=
s the=20
type of |hctx->size|.

Thanks,
Owen

On 12/28/26 12:14 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] HID: bpf: Zeroplus fixup swaps BTN_WEST and BTN_NORTH vs
>    gamepad.rst
> - [Low] HID: bpf: signed-unsigned comparison of hctx->size in
>    zeroplus_fix_rdesc()
> --
>
> commit d2d887ea44b9a8b9b064fc6f9a2ed513a27487e6
> Author: Owen <the.coding.email@proton.me>
>
> HID: bpf: fix input mapping for Freaks and Geeks A11
>
> This patch adds a HID-BPF report descriptor fixup for the Freaks and Geek=
s
> A11 gamepad (0c12:0e16) to relabel its right-stick and trigger axes and
> assign explicit button usages.
>
>> diff --git a/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.=
c b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
>> new file mode 100644
>> index 0000000000000..ddaeb87887be2
>> --- /dev/null
>> +++ b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
> [ ... ]
>
>> +/*
>> + * Replace the consecutive Button Page range with one usage per report =
bit.
>> + * The slot numbers are zero-based and refer to the unpatched descripto=
r.
>> + * Use the face-button codes reported by xpad for Xbox-style controller=
s.
>> + * Map the Home button to Guide. Expose the separate pad click as an
>> + * additional gamepad button using Button Page usage 17.
>> + */
>> +static const __u8 button_usages[] =3D {
>> +=090x09, 0x04,=09=09/* Slot  0: X           -> BTN_X */
>> +=090x09, 0x01,=09=09/* Slot  1: A           -> BTN_SOUTH */
>> +=090x09, 0x02,=09=09/* Slot  2: B           -> BTN_EAST */
>> +=090x09, 0x05,=09=09/* Slot  3: Y           -> BTN_Y */
> [Severity: Medium]
> Should Slot 0 and Slot 3 swap usages 0x05 (BTN_WEST) and 0x04 (BTN_NORTH)
> to match Documentation/input/gamepad.rst?
>
> In hidinput_configure_usage(), Button Page usage 0x04 maps to BTN_NORTH
> (0x133, BTN_X) and 0x05 maps to BTN_WEST (0x134, BTN_Y).  Mapping physica=
l
> West (Slot 0) to 0x04 and physical North (Slot 3) to 0x05 follows legacy
> xpad rather than the physical-position rule in gamepad.rst.
>
> Userspace following the Linux Gamepad Specification will see BTN_WEST and
> BTN_NORTH swapped, and once distributed via udev-hid-bpf this becomes
> user-visible ABI.  Compliant in-tree fixups such as hid-bigbenff.c map
> Slot 0 to 0x05 and Slot 3 to 0x04 instead.
>
> [ ... ]
>
>> +SEC(HID_BPF_RDESC_FIXUP)
>> +int BPF_PROG(zeroplus_fix_rdesc, struct hid_bpf_ctx *hctx)
>> +{
>> +=09const size_t new_button_usage_end =3D BUTTON_USAGE_OFFSET + sizeof(b=
utton_usages);
>> +=09const size_t added_bytes =3D new_button_usage_end - BUTTON_USAGE_END=
;
>> +=09const size_t new_size =3D sizeof(original_rdesc) + added_bytes;
>> +=09__u8 *data =3D hid_bpf_get_data(hctx, 0, new_size);
>> +
>> +=09if (!data || hctx->size !=3D sizeof(original_rdesc) || !matches_orig=
inal_descriptor(data))
>> +=09=09return 0;
> [Severity: Low]
> Will hctx->size !=3D sizeof(original_rdesc) trigger a -Wsign-compare warn=
ing
> when built in udev-hid-bpf?
>
> hctx->size is signed __s32 while sizeof() returns size_t.  Downstream
> udev-hid-bpf builds files from drivers/hid/bpf/progs/ with -Wsign-compare
> and -Werror, as noted in commit e43d74d66b5e ("HID: bpf: fix some signed
> vs unsigned compiler warnings").
>
> Casting sizeof(original_rdesc) to (__s32) or checking hctx->size < 0 firs=
t
> avoids the warning.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228165945.27=
353-1-the.coding.email@proton.me?part=3D1

