Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796184922;
	b=0RrnyelUHpCLnMm3/Oj2o88y8oP84HowlMEaZ7lqKgEUhuOyrkeDk1/oIqPHsD2Mka0H
	 xPe/6Bp41JFnevNfZ+WBKndIGki6ANBIa798el8CvZ/fXsWBVr+5E/B8nwLE/6ZcZmyU5
	 CpzFuJZNlbjurVOQtgPqWWfSbO38ttcPk/qIjP0jF3Tg91UwG/pPCSOGLQUvfpXbXT91o
	 2ChaltrQFzqneWkZYEfzb1jWgraCICjzM2mw2XqtSmyhWVUANCUpWH4Fp6XLgf8uqfrMr
	 Ilo9Rvbh0uT34/qPEOoUdCrtMSrCYrdDegJ0dWnlSdSNEfyrRex6pA2s59AXdnv5kzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
	b=Odx8/TAnIARLAouhFACkFryvVebu3SGWKrkNCZ2T0oaielEugMuxnUmMRf93kgA9Xdmi
	 /AWn+PSCFNv7huAm7vrCq1kooehNdxNdf0rV4sqeo6fA2I3d/MCZLeA97LeB6yNEvgnYZ
	 nk4fy8nSDVuTSnhKSC1V7Xa81DCkhT24JjtsPSeB2dUEK9CEkPaeoT3i1eOmQjV6Imjvk
	 C4x7zsFA1HIDyBwVe8lzPGPMkAPF1amv8KWD4Ohnc4bg7sChy5I5CzSKZRbu4IoTEnwzF
	 8jR0rbsJlnynwDVUIbh6rnB1w0FqAuI6In1j5p6unIwSCIYv23iwSB4TOtMU+Bz7cag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPt3MyX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E31606A32C
	for <linux-input@vger.kernel.org>; Wed,  2 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPt3MyX+
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so121444891fa.3
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 20:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796184920; cv=none;
        d=google.com; s=arc-20260327;
        b=g/dzODWUCIRfWT8UZYyhpXfo4QR39kVNFq1u97r83s2bHmPFnxG3FROohsHTZG9ycg
         lm4Qd6wjPXI0/c9IdqR4FaYMzXeVdP70KMCTye4oJKXFBIR2VFdfZgGHP7KUS5Aod3bC
         Jzp+5IT2cYcTdoyTryVU7W7mmhEb7ZpfMMYjQ7/7WRadyabqTBQsoND0xF8JQn7wK0XT
         UIzZFT9GnBG/hHYBY9hLp5wwQTZcU/jMc582SMVEMCH4aSQIm5fudDoJVjJKszcVZl/3
         RuyY0VWHO+XwVXEh5krGxh99uRiWgVnyxqktkFF22OfBBAEeuotTU4/kKuYVEz3QqBkh
         uP0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
        fh=52wI17rmrp6vGaKdOsEORclFCAXiy4heQ1K4hcR4VkY=;
        b=RPHu4HkT7npxq/ooHPRdMv1hDa2e92cYdD+ju8d7ceSxJ2QieS+ls7IsXEXLEogJoF
         bmmZQKl8kn5ULcNu/aoKlogd6UtB06Y1CecmD9rk2+8F94O3PrWSvhdWrSE5b727sMHz
         FKSbKwmkEwJED4vAYgyjuDdiTDRR2y4FTM+3XLL9iHZv5HXOZM07EmjnfdABBnIZb3pv
         j9HcCgzzTzE9N1X8OIxASvm7TFStkscTfIn4k0GgaHPjNVAMDENPIwZyzjU1vksWQM7s
         c0zoCQZRN+QIE08NvOVjrJ6Z89PLieuwNOAM+4kYuPKF0MbU2GXRjOwCcaexL1j7ahKv
         /vtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184920; x=1796789720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
        b=wPt3MyX+4dze8mLJE1KIgzh27u/uefC1ymYK5aDNjNluIMgHD6JsDGq6BpxDzTfToQ
         MTDr03opqxqXeqvovtTO/RW7wKRiRalrlM8yw91rgv6vTp3TovdnVYRhdm80OB0WCUX0
         jeWLijxZ/xcNHuLgWDvE4hrRQK8X9/t4w27FlSLmydx8ZAge6faYc6EKcSdqgc8ougeS
         dlv+yrPPoAbFfEkFtXLD0ogCnnwew7pDGIc8QQXxWA4hryIAGiyPA13SxXg0x/qC79oa
         SaT6f5THG/3Y9CGRL6KT332qSUOzbgbm9Yfs0pnCSrXSOJTdAUy1ltz8nEna3NyM5JHB
         AHhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184920; x=1796789720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzzfPXfiVQyFuoCbi1vFpqb/eCTdnvxtalUMcvcSrCU=;
        b=sVJVVi8i2JPcbx90KT447ZF16khcGY/IdhGFthq68yBrj7dMSJYeEnTCjQw7TLjS4A
         rprJBf7KdyotVEKGABV2cq3oQVCl4k7zxErh8TxM2pzTvNC4ckbjSYWWzNNODaRgECJX
         lfR4f2Z+G+HM9qnGrqdTSLpF+rAen9E8pdnplw85/SJdgKetn0Rv8s8tGHgU+ktw6ZTZ
         N/5zzAsgCzwcgs2BPbv+7MYfJGYH5SSOD6BpLn8xqxZP/1dnrrwi155/7kK600n7ni2M
         /FJgSAjHVjChm+HMyRqYYBhAYvmCCeqaOyVtldDbrkXYesR8Yu2P1Qiem3a/Qxfr/TX5
         quyQ==
X-Forwarded-Encrypted: i=1; AL+hErFAEzxg51L/UIH3wL+/L2RlzgiHJwJN8JWbGEtTvIOIyPt5KHfsxiQbK7n9Xq62ztogirigsN5ySl1GEw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/nU9eTa8GGs8q9as1iu2jsf5rleqiZcuKE/H7BFML44GXotMr/
	RXsE67yznsZBPFN5JwdWvJbchJbceNoQ1vOwEsfJt5IIYO+1J/17JUt72+IYziMv1u5Ryl5xITD
	la2KpWBKuU1nW1UXOnYaoZ45cgl+CpS8=
X-Gm-Gg: AZFdTZdePZslcx3IH91vWR6FxAmxjG6YhkaO8Y0Ri87wf4SRPOq/9jwOT+UpdwIFVmH
	IWWdkeeKDcquI+3AcfG5SDc/qInUH3kp4GnPio1VmX0I0r/rjbaTC9Dt5yF5JmpSSX4TvUU9+Q4
	EhsOtm9RvbXKdWgvoSTyoYMYwLadOuQBJht6daS0fB7K5VvhxThNk9PLJEI6vLkVpdOh4MN1cp6
	vRrmzG0w382yc8b4AeA58JSmpLv1KwjM8kOPj0u05VPy1yXcQexufg9AD4EI6W5pAXjJ8sQL8Jf
	M9f+rOEEMeT70KaV9s481O0Agg7DbhHjn0v5IJAO+kQikTGFTENDb+uGV19Jxymv8ZPVrPHOoRV
	+9R6lPzX599KDw8oHoITHCb3Xj+bb1EA6po5Zbqgb3jMqRc9OnEPLmai5sqU3fF06Q4Lo+CWknl
	t579DU4lBBr5AYCUPAJPcMGKEJTA==
X-Received: by 2002:a05:651c:a141:b0:3ae:bb4:ce29 with SMTP id
 38308e7fff4ca-3ae7f9efd03mr114152431fa.6.1796184919601; Tue, 01 Dec 2026
 20:15:19 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261021200841.75370-1-vishnuocv@gmail.com> <p550o127-q5os-8rqs-490q-593prs90570q@xreary.bet>
In-Reply-To: <p550o127-q5os-8rqs-490q-593prs90570q@xreary.bet>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Wed, 2 Dec 2026 13:14:40 +0900
X-Gm-Features: Aa3M54oiKUkJ3MKXvMPR29HIXgkr5km3tFc0V6zy6ZsrCuSGYTmtVTopTx5HznY
Message-ID: <CABxCQKscL7mb4DUzoVysfkxzYGkFJCmiD=aNf+bsGata6xe86g@mail.gmail.com>
Subject: Re: [PATCH] HID: lenovo: Add keyboard backlight support for the X13
 detachable folio
To: Jiri Kosina <jikos@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, bentiss@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, vsankar@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jiri,

Thank you!

On Tue, Dec 1, 2026 at 8:55=E2=80=AFPM Jiri Kosina <jikos@kernel.org> wrote=
:
>
> On Thu, 22 Oct 2026, Vishnu Sankar wrote:
>
> > The keyboard backlight of the ThinkPad X13 detachable folio is reached
> > over HID rather than through the EC, so thinkpad_acpi exposes nothing
> > for it and userspace can neither read the level nor set it.
> >
> > The folio takes and reports the level over the same vendor reports this
> > driver already uses for the Fn-lock, mute and mic-mute indicators, so
> > register a kbd_backlight LED class device on top of them.
> >
> > The firmware cycles the level on Fn+Space by itself.  Report the
> > resulting state to the LED class device instead of the keypress, which
> > userspace would otherwise act on a second time.
> >
> > Tested on a ThinkPad X13 Detachable (17ef:62af), BIOS R3IET32WM.
> >
> > Suggested-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> > Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
>
> Applied to hid.git#for-7.5/lenovo, thanks.
>
> --
> Jiri Kosina
> SUSE Labs
>


--=20

Regards,

      Vishnu Sankar
