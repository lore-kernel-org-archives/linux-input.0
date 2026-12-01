Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088311;
	b=brVrnc02VxO6E8FVXLTAioNked64pC+XWEXqxl+A3bSkvGGDetfqNni6kVNvHskc4oTl
	 W7LM2qGWHs1Dp3OPP2m0I3XR6+BmmQ/ie8bCqETUVSbIOVn6sXZPHH6aXKT3oAkdtr49j
	 LUi4JnW2pFSkM4/Dqja020hNyrva2vhKgXOUaYtlnmgViA6pXq+axYIJV1aLU+UohPVvX
	 UxStDlALHMp9OheTggSBQ7WCdkpy+qUt1fTqqSK2yk+U4REtjsXHTMRWnFS2mq4U9mLWj
	 rJ9V8tRGDaVDO05ikkA9FLO7JjnSUyG+U21jSHKwaCcuFPh0mauK/3VwlzaqILLufFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L+GlSCBMbpLosD299p3zgqBOMvLGd4aj8h3RbPMtctE=;
	b=4B81ps1jhMJKFk/5Dyl3ayLACGokoWpBFGeKKp56pjlsD8ti+0OkHQDpfR0L8XPBoe5B
	 8kSulJ8IunlziFO/6+fVc8XX/b44GadLEBFdI/egVB3jBEb52+h/cXzRxitFZEvvIWeg7
	 z1VHL13vQvhmoGxxYbQZa7IdgQvoGes7CkDvlqEL1mZwEtgGooOjL4tIFxRGvugdv5MMF
	 PiWLOEmZvDzoXbntIFwWe1FETLpRe2YAVtgv2kEUfN3LBAvGlTsdys/GgekpJ2YqtIi9M
	 p7ICEm4ClcHxEoff3GDQ8+TaGYyYdq4Tc+urXwR7H/SGJdfkaPMlv0u1UAlCM6XY15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix+Hnin8;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3292D606A325
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 01:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3292D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix+Hnin8
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso18612390c88.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 17:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796088310; x=1796693110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+GlSCBMbpLosD299p3zgqBOMvLGd4aj8h3RbPMtctE=;
        b=ix+Hnin82NFedsp63JEwbF9IAZ1kqxs5DnnJNWyjkATJqnskCiD+GHqjfCtBmm0OzP
         Ds5hdp0NWmT6Jzx5WxBe2rXcP/w2gDOG3U+RzhGkKJvofe9v+u53lmqsdeTQn8VIN01j
         nQ9Vhx05MDMGAp9bsTnWwR5sbeDmQnKCuLArvef+niOob+tBdLcF70yo6yVNavV5Tfm2
         0Ve5izwL/E5ua3UGBXqK3AHq4V9BHitmzxsNO6i3LmFZFAkKq+v7EWb+BgF0rSnRjJ+i
         Iy9SxoSNvugmpLPFpNlbsT8Y2JwgCR1hiTkTwpRm/ekTtyIxH08rXPeShhx/NRRlM7E3
         W/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088310; x=1796693110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+GlSCBMbpLosD299p3zgqBOMvLGd4aj8h3RbPMtctE=;
        b=ys+XQ31d/qxqzhcPyntKuxFtOocZQNCk1+5nOScMG/rWUZ3xX7mTxrKU3ln58uKmrF
         Sl71A9OKio/+PsXUcc0ZiwUK+v3t+IjsLFgp5wNxycykeDNB5kL3DLnn8H2hzu5ywpLf
         8T0JJlJUbjwjNzR+VQH0mj+NEL9Er+mw+RiFnOeXDJs7fGz/CEXUYZswo9zKRNYVRqbf
         yjfnzPESmyc6d7EJjLXca0AxfPhrHk4uAqu+tZHy+iS1CPeQ9FWyY1kdGc7V2le53U6m
         LBaPqEZHanEEcUn2F31v+EibQ9UnURPyTk5V8ODb4HRRdaLM3GEKY3/pCBSs1qJsfudb
         fXXw==
X-Gm-Message-State: APuU4Z+yLexEUSr7FOlRJCCLQF0bTcwbiZE237kAAEBbO4d9O3DE1ded
	A16niEGWQrpd1RfZs4dXfPyGw7R7Y/in9j0V9AMhqhulWpe8ZC8poFtvlLXYcw==
X-Gm-Gg: AZFdTZf8F0LGKUULFaWvJL+RL2FhcKqSIJwM1hxOaJan2BpRAmzTGQ6psDai5HdGEgE
	TcGurXgG8Qq5lRPg6VYRm1J8pvDlQBR0Q6fgWo3FISTk3Wg5sNEcAb07LOXJUW5n5u2dwVIpLw2
	hEyb03NCDd5laiyATLj9InWau1Kf3CDu21jB1mLsd/TeJVYGIpBvhPIffyNykv4eWwFfu+MkFJb
	HhOihURrE6Ze1ttKHMXZtNeOIlkfbrDlKwNJN2MMnkdOCXu1dN7+95dQQfmKcvvOFLBC0aBO5dM
	8P0vrgqE8wCh66K4+11br7ZB7ZYyzfOS9Fq5IXyTzcIjgd0LxkPWa7aH/6K5Kr9EMyHqlhQNesh
	zQI118kIkE+2mfhle4EZv6/KaSbsmK8Q781KheTCXNqMV7kCCEIHu4vcD50yTQLuhXk7+tgdImi
	p1u4ArCPW5CBwx2IFFMOmOLudg2zXL/RmdFdU2gq+s85TZeV0NCfpfdhtBzLt6OS6d1rP0EHaDC
	qT0vkqyFH9oFGVpA1XSBcnV50D60H3zxqnKAGR98WHfaesO7lCGxRWRPAsC/4T2JLaCZ3vHl269
	kjiPaWIJXrxHbXrO+vMBKo6XorpfrdXj95JAvJNPWl5KbuGm7Ay5YQXCSlXS17yZto+derEEfSr
	z0QBnNxFGDbmLhlAjEaG+iC8OF2kPNA==
X-Received: by 2002:a05:7022:285:20b0:1b5:75d1:3c98 with SMTP id a92af1059eb24-1b575d13eeemr25046955c88.8.1796088310188;
        Mon, 30 Nov 2026 17:25:10 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm78567761c88.3.2026.11.30.17.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:25:09 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ana Veto <green.koala2979@fastmail.com>
Subject: Re: [PATCH v3] HID: hid-msi: Ignore unexpected 0x06 ACKs outside WRITE_PROFILE_DATA
Date: Mon, 30 Nov 2026 17:25:05 -0800
Message-ID: <20261201012506.2313913-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261116134633.5498-1-kenhou@kenhou.net>
References: <20261114101045.21986-1-kenhou@kenhou.net> <20261114125059.17772-1-kenhou@kenhou.net> <20261116134633.5498-1-kenhou@kenhou.net>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 16 Nov 2026, Kenhou Iijima wrote:
> Only WRITE_PROFILE_DATA (0x21) waits for a generic 0x06 ACK; reads wait
> for their own ACK command types. Complete send_cmd_complete on an ACK
> only while WRITE_PROFILE_DATA is pending, ...

Kenhou,

Dropping the drain work and the .reset_resume hook deconflicts my pending
series that uses it to re-read the gamepad mode and the RGB profile after
a bus reset. Thank you for that.

The guard can still be completed by a subsequent WRITE_PROFILE_DATA within
the ACK window.

  t=0      store: WRITE_PROFILE_DATA, then SYNC_TO_ROM with timeout 0
  t=4ms    ACK 1 arrives, consumed by the orphan_ack_pending path
  t=10ms   next store: WRITE_PROFILE_DATA is the outstanding command
  t=560ms  ACK 2, the commit ACK for the command sent at t=0, arrives.
           With your guard it matches waiting_cmd == WRITE_PROFILE_DATA,
           so it completes that write. The store returns success for a
           write the MCU has not acknowledged, and the write's own ACK is
           then discarded because waiting_cmd is NONE by then.

If we add a counter of the ACK's incremented when the command that
produces it is sent, and drop it wherever it lands, then we can satisfy an
arbitrary number of sequential calls. Something like:

<8>
---
 drivers/hid/hid-msi.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -339,6 +339,7 @@
 	spinlock_t profile_lock; /* Lock for profile_pending read/write */
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
+	u8 late_acks; /* Second generic ACK the MCU still owes, guarded by cmd_lock */
 	struct mutex cfg_mutex; /* mutex for synchronous data */
 	struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
@@ -531,6 +532,12 @@
 			break;
 		}
 
+		if (drvdata->late_acks) {
+			drvdata->late_acks--;
+			dev_dbg(&drvdata->hdev->dev, "Dropped a counted MCU ACK\n");
+			break;
+		}
+
 		if (drvdata->waiting_cmd != CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
 			/*
 			 * Only WRITE_PROFILE_DATA waits for a generic 0x06 ACK;
@@ -619,6 +626,15 @@
 			reinit_completion(&drvdata->orphan_ack_complete);
 			drvdata->waiting_cmd = CLAW_COMMAND_TYPE_NONE;
 			drvdata->orphan_ack_pending = true;
+			/*
+			 * SYNC_TO_ROM and SWITCH_MODE answer a second time, long after
+			 * the transfer that produced it. Count the extra ACK so it is
+			 * dropped wherever it lands rather than taken for the reply of
+			 * whatever command is pending when it arrives.
+			 */
+			if (index == CLAW_COMMAND_TYPE_SYNC_TO_ROM ||
+			    index == CLAW_COMMAND_TYPE_SWITCH_MODE)
+				drvdata->late_acks++;
 		}
 	}
 
@@ -652,6 +668,7 @@
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
 		drvdata->waiting_cmd = CLAW_COMMAND_TYPE_NONE;
 		drvdata->orphan_ack_pending = false;
+		drvdata->late_acks = 0;
 	}
 	return ret;
 }
@@ -2028,6 +2045,10 @@
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	/* A counted ACK can be overtaken by suspend and never arrive. */
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+		drvdata->late_acks = 0;
+
 	return 0;
 }
 

</8>

If you apply this on top for v4, please add these before your SOB:

  Co-developed-by: "Derek J. Clark" <derekjohn.clark@gmail.com>
  Signed-off-by: "Derek J. Clark" <derekjohn.clark@gmail.com>

Thanks,
Derek
