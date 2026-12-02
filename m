Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207395;
	b=udDb7+6F7FKbOhWwDT9brlcNPxjOImCgT02oUZ27xUD1Jtdd7F00Ep4cVXOSoP+P0s5u
	 hlw3NZt1cabuKlrCTXh3qc1SC8TVsfmi+aVaknY+0KRUL1QJ9DZlmIVI1WnhId1FEuynB
	 C8yM+BaXmoF5tovbvRYjBWc2Y4zN+ScZn8u5v+MtvBJi0CZPDPeNf5x2a00Ss+E/0dLIR
	 bGjtUd7qYk6GYhFjsmWTuYCC5AHXFvwr+QbUjGfrd5BHxLpQKqT1MxclEAoAeYtzZP43C
	 k1t4PDoEsoYtklpiDB9nnUCsigP4dZdrAwIzerKX8w0QhGb475j1OCOBkjCR6kKSLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207395;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=M83c5xGo1SIaHP9TglLNnefXygae0dZE+fYgibA+tbc=;
	b=uoZProgLWJSl9C2mMLudaFl5HlF5NQovDPIk5kZWak3D/w13OtW09nBQJTHHTjAaKPDl
	 3gRJvNv9XOpFoyjD/tELtArOM9/I3uNoWhDamgvZ1+xx7d4mOSJn/w/szKc4icuSygGhU
	 FYFSzKsxHacWFgz7L/ATyrGuuBCdsaXR+JwpRRliH+WydIZSfDDkX/xlyliU0cIjecFZJ
	 GrvtvVW595uieW9ee5rIKY+jdtbE8+AanzDIV26MZfiRbJLcUlTCSE6Cnto8SI0w2AMGe
	 iR0HADjOEWGfgOIO1PtUCINHMplWtJXt4n6MoidKNLvMe9N/VOMRzrjK8QfJ/H+ZAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=NlMrZxzj;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399E2606A323;
	Wed,  2 Dec 2026 10:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399E2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=NlMrZxzj
Received: from [10.10.11.130] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 8A6DE2FC0092;
	Wed,  2 Dec 2026 11:29:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1796207391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M83c5xGo1SIaHP9TglLNnefXygae0dZE+fYgibA+tbc=;
	b=NlMrZxzjrk717AGBFFsw1dAo9TW4e87FpMRJguzyC0Nby9eEsrlwx3ttswPo4sM+jM5prr
	01tZIK2eROYgtQmNkoJbAyxhHY8NIjXRMB7z1Q+elXAkfQuBTFdG2TNwG9NGT0+6ll5e0r
	FXs05ryTSHCC12UYI2XNhRk1XGHHnNc=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
Message-ID: <585f579f-7bd8-455d-a5a0-d0a800ca298a@tuxedocomputers.com>
Date: Wed, 2 Dec 2026 11:29:51 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: On the hid-lamparray design
To: Rong Zhang <i@rong.moe>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>,
 Jiri Kosina <jikos@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Henrik Rydberg <rydberg@bitmath.org>, Angela Czubak <aczubak@google.com>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
 <e68d513a-dc81-44ce-b74e-4ce15e055dd7@tuxedocomputers.com>
 <46649abf4d02743350f4358ca9ed4adc8be573da.camel@rong.moe>
Content-Language: en-US
From: Aaron Erhardt <aer@tuxedocomputers.com>
In-Reply-To: <46649abf4d02743350f4358ca9ed4adc8be573da.camel@rong.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am 01.12.26 um 18:39 schrieb Rong Zhang:
> Hi Aaron,
> 
> On Tue, 2026-12-01 at 12:07 +0100, Aaron Erhardt wrote:
>> Am 29.11.26 um 18:52 schrieb Rong Zhang:
>>> Several weeks ago, I bought a Logitech MX Master 4 with haptic feedback.
>>> The hid-haptic already supports the Haptic usage page, but it only works
>>> with hid-multitouch. I am also working on adding support for the
>>> LampArray usage page recently [1].
>>>
>>> The two drivers have a common characteristic, i.e., they targets
>>> specific HID usage pages instead of specific devices. This leads to
>>> additional linkage dependences because the device drivers need to call
>>> functions provided by the usage page drivers.
>>>
>>> Logically, the dependence should be reversed, i.e., a usage page driver
>>> should be an optional component of the associated device driver and is
>>> only loaded by the device driver when the device has the usage page.
>>>
>>> Introduce hid-plugin framework for loadable plugin modules to achieve
>>> the said logical dependence. Each plugin has a unique hid_plugin_id when
>>> enabled, so that HID drivers can connect to it accordingly. The
>>> framework loads the plugin module when needed. Once loaded (or if the
>>> plugin is builtin), plugin connection only requires an RCU dereference
>>> plusing an module refcount increment. Once connected, the plugin's
>>> private data is initialized with its pointer stored in hid_device.
>>>
>>> On HID driver removal, all HID plugins are automatically disconnected.
>>> When a plugin turns out to be unsuitable for the associated HID device,
>>> it's disconnected early to release the resources.
>>>
>>> When a plugin is disabled, its ID maps to HID_PLUGIN_DISABLED, and calls
>>> to the plugin helper functions are eliminated by the compiler.
>>>
>>> With the framework, convert hid-haptic to the first plugin. After the
>>> conversion, it connects to hid-input and becomes a generic plugin.
>>>
>>> The first few patches fix pre-existing bugs in hid-haptic and
>>> hid-multitouch. Then the later patches refactor hid-haptic, implement
>>> the hid-plugin framework and finish the conversion.
>>>
>>> I volunteer to maintain the framework as well as its plugins, including
>>> hid-haptic and future ones.
>>>
>>> Thanks Benjamin Tissoires for the inspiration for the implementation.
>>>
>>> [1]: I know Texudo folks are working on adding hid-lamparray to connect
>>> it to hid-generic. I am not in favor of their design, so I decided to
>>> write a new one. In my local tree, I've had an independent
>>> implementation with HIDRAW sniff, autonomous mode as an LED trigger,
>>> RGB/non-RGB LampArray support, per-key LED device support, etc. I will
>>> submit it once this series settles.
>>
>> Thanks for your feedback! I would highly appreciate to hear your comments on
>> our patch series. 
>>
> 
> Thanks for working on this, too. I am not replying there as I am busy
> these days and don't have the time to seriously review your series. I
> will share my opinions based on my recall when I read your series the
> last time.

That's understandable. Thanks for taking time to reply!

> 
> I originally noticed your series in July and tried it out, only to find
> it unable to work on my device because it overfit your devices. At that
> time I found myself very confusing about the design, so I try figured out
> my own design and implemented it.
> 
> I am not an HID maintainer (though I have maintainership elsewhere) so I
> am just talking about my very personal opinion:
> 
> I believe your latest series should work on my device based on my glance,
> but I am still not in favor of the design because it's still fragile.
> 
>> The hid-lamparray module is designed is to make it easy for
>> other drivers to pick it up as a dependency. 
>>
> 
> It's not really easy. A standard HID usage page should be wired to hid-
> input, so most drivers can take the advantage of it without any
> modification, which is also why this series exists. The hid-plugin
> framework is designed for exactly these use cases.

I never heard about this, but it sounds like what I want.
I'll check it out.

> 
>> The only reason to include it in
>> hid-generic is to keep the generic functionality of keyboards that are also
>> lamparray devices. 
>>
> 
> IMO this is where you made a mistake. hid-generic does not provide any
> "generic functionality", it's just a fallback wildcard driver that
> connects devices to hid-input which provides the things you said.
> Thinking about that, it's very natural to wire standard HID usage pages
> to hid-input.

Same as above. Thanks for pointing this out.

> 
>> Otherwise, a separate lamparray driver would take over the
>> device, leaving the keyboard in a bad state (LEDs working but no typing). If
>> there was another solution but to hijack hid-generic I would also prefer that.
>>
>> On the other side, per-key LED support is not planned for our driver unless the
>> maintainers agree that this is acceptable in the kernel. 
>>
> 
> I don't think the issue is about how it can be accept, but how correct
> the implementation can be. Handling so many LEDs is tricky, but it should
> be acceptable as long as we can synchronize everything correctly and
> expose correct semantics to userspace IMO.
> 
> I have some experience of working with the leds subsystem so I believe
> per-key LEDs can be implemented right with its APIs. I can also extend
> the leds subsystem if, in case, it shows some shortages.

Ack.

> 
>> In general, we should
>> settle the debate what should be included in the kernel and what is supposed to
>> be userspace. 
>>
> 
> No one is arguing about that, and the debate has settled years ago, or am
> I missing anything?
> 
>> In the meanwhile, OpenRGB has already gone the hidraw route and I
>> think it's feasible to completely handle this in userspace. 
>>
> 
> I believe the result of the debate meant "we should honor hidraw whenever
> it takes control", and not "we can't provide more functionalities than
> userspace".
> 
> Apparently, by deconflicting them correctly we can get *both* plentiful
> kernel control and plentiful userspace control.
> 
> It's OK if you want to implement things step by step, but if the
> implementation is inherently broken you could accidentally break both.
> The use_leds_uapi attribute is such a broken thing: it can't really track
> userspace consumers.
> 
> For example, if we have two processes, whateverRGB and howeverRGB, and
> both poke the attribute, we will be in a horrible mess: once whateverRGB
> writes 1 to use_leds_uapi before exiting, both howeverRGB and kernel now
> controls the LampArray!
> 
> Besides, no one will recover the attribute when the process crashes.
> 
> OTOH, the permissions of the hidraw character device and the attribute
> may be different so relying on the attribute is also prone to permission
> misalignment.
> 
> The only reliable way to deconflict userspace and kernel is to snoop
> hidraw.

Thanks for your thought. This indeed sounds a lot better than the approach
we took so far.

> 
>> Either way, I would
>> like to have some clarity soon.
> 
> The above comments are basically the same as Benjamin's replies in 2024,
> see:
> 
> https://lore.kernel.org/all/vjd5xqgd2gsyz4ubgk6eusuyqdtxpdw6vogc5u537x2a245xcj@m2twppbxea4p/
> 
> 
> Before finishing this reply, I decided to have another glance at your v7
> series, and had some very offensive and hypothetical thoughts about your
> series. If you don't want to hear them, please don't scroll below.
> 
> ...
> ...
> ...
> ...
> ...
> 
> I have no intention of undermining anyone, but you don't really seem to
> understand how an HID driver should work.
> 
> In the earlier revisions of your series, you missed hid_device_io_start()
> and hid_hw_request(), so hid_hw_request(GET_REPORT) never receive
> anything. Unexpectedly, you decided to add a quirk table to work around
> it!

To be fair, I took over at this state and the quirk table was the first 
thing I removed.

> 
> I just checked v7, the quirk table is gone, but both calls are still
> missing, and you hack the issue by combining hid_hw_raw_request() and
> hid_report_raw_event(). What a misuse!

It might sound weird, but this is the stuff I've been waiting to hear.
I had the feeling of hitting a wall with the current approach, but had
no feedback from anyone with experience in the subsystem. Maybe I would
have ended up with a better solution if I hadn't started with the broken
state that was handed over to me, but that doesn't matter now.

> 
> Moreover, the implementation still overfits all sorts of things: uses u8
> to store update channels, assumes all lamps to share the same attributes,
> etc. Not to mention the issues found by Sashiko.

I gave up fixing those things, at least the Sashiko reports, because of
the more glaring issues that became obvious to me, but without an idea
of how to fix them (thus waiting for human feedback).

> 
> Sigh, now I can recall why I didn't send a review when I first saw the
> series, but decided to reimplement it myself following Benjamin's
> suggestions of which I am in favor.

I understand your disappointment with the code, but letting us know would
have been super helpful. Maybe there was something Benjamin commented 
that I missed, but it seems like I didn't get the note, unfortunately.

> 
> Speaking of my implementation, I will find some time to polish it and
> make it public in advance (I originally decided to defer it until this
> series settles).

In this case, I suppose it makes more sense for me to wait instead of
incorporating your feedback, I suppose. Either way, I'd be happy to
proceed and help you even if it's just testing the patches.

> 
> Sorry if my words were too offensive,
> Rong

No worries, that's exactly what I needed to hear.

Best regards
Aaron

> 
>>
>>>
>>> Suggested-by: Benjamin Tissoires <bentiss@kernel.org>
>>> Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc35inqda3exwzs3tk3ff@oagat6g46zto/
>>> Signed-off-by: Rong Zhang <i@rong.moe>
>>> ---
>>> Changes in v5:
>>> - Manage HID plugins' private data in the framework
>>> - Disconnect all connected HID plugins on HID driver removal
>>> - Add debug printk()s to track (dis)connection and (un)registration
>>> - Only use HID_PLUGIN to build Kconfig menuconfig, rather than having
>>>   plugins depend on it
>>>   - Enable HID_PLUGIN by default to ease Kconfig migration
>>>   - Build the hid-plugin framework only if HID_PLUGIN_CORE is selected
>>>   - HID_HAPTIC selects it, so that olddefconfig preserves HID_HAPTIC's
>>>     old value
>>> - Connect hid-haptic to hid-inpput
>>> - Convert hid-haptic to a generic plugin
>>> - Add a quirk flag for Logitech MX Master 4
>>> - Link to v4: https://patch.msgid.link/20261125-hid-haptic-kmod-v4-0-03713a89f656@rong.moe
>>>
>>> Changes in v4:
>>> - Drop get_device()/put_device() and try_module_get()/module_put()
>>>   completely, as they are needless now (thanks Dmitry Torokhov)
>>> - Drop synchronize_rcu() during registration as other drivers do, as
>>>   there is nothing to protect
>>> - Link to v3: https://patch.msgid.link/20261113-hid-haptic-kmod-v3-0-e7dfa8766c0d@rong.moe
>>>
>>> Changes in v3:
>>> - Correct the Fixes: tag of PATCH 4 (thanks Sashiko)
>>> - Add missing Return: to hid_plugin_register()'s kernel-doc (ditto)
>>> - Fix the return value of hid_haptic_connected_to_input() when
>>>   hid-haptic is disabled (ditto)
>>> - Link to v2: https://patch.msgid.link/20261110-hid-haptic-kmod-v2-0-b835a067cb62@rong.moe
>>>
>>> Changes in v2:
>>> - Reject touchpad applications with non-force units (thanks Sashiko)
>>> - Only call runtime methods if the event source is the same input device
>>>   as the stored one (ditto)
>>> - Rebase on top of v7.4-rc2 due to the devm_kzalloc_obj() changes
>>> - Link to v1: https://patch.msgid.link/20261102-hid-haptic-kmod-v1-0-a3de5626dade@rong.moe
>>>
>>> ---
>>> Rong Zhang (13):
>>>       HID: haptic: Get rid of input_ff_destroy() in error paths
>>>       HID: haptic: Fix use-after-free when draining workqueue
>>>       HID: haptic, multitouch: Check haptic prerequisite properly
>>>       HID: haptic: Postpone GET_REPORT to init
>>>       HID: Add hid-plugin framework for loadable plugin modules
>>>       HID: haptic: Convert to a loadable plugin module
>>>       HID: haptic: Adopt pr_fmt, dev_fmt and hid_*() printk helpers
>>>       HID: Add Ordinal page defines
>>>       HID: haptic: Handle list reports separately and make auto trigger optional
>>>       HID: haptic: Decouple from hid-multitouch and support other devices
>>>       HID: haptic: Add quirk table
>>>       HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to disable retriggering
>>>       HID: haptic: Add quirk flag for Logitech MX Master 4
>>>
>>>  MAINTAINERS                  |   7 +
>>>  drivers/hid/Kconfig          |  24 ++-
>>>  drivers/hid/Makefile         |   4 +-
>>>  drivers/hid/hid-core.c       |   3 +
>>>  drivers/hid/hid-haptic.c     | 444 ++++++++++++++++++++++++++++---------------
>>>  drivers/hid/hid-haptic.h     | 181 ++++++++++++------
>>>  drivers/hid/hid-input.c      |  50 ++++-
>>>  drivers/hid/hid-multitouch.c |  41 +---
>>>  drivers/hid/hid-plugin.c     | 172 +++++++++++++++++
>>>  drivers/hid/hid-plugin.h     | 208 ++++++++++++++++++++
>>>  include/linux/hid.h          |  25 +++
>>>  11 files changed, 906 insertions(+), 253 deletions(-)
>>> ---
>>> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
>>> change-id: 9644469a-hid-haptic-kmod-4e8e420f8e5f
>>>
>>> Thanks,
>>> Rong
>>>
>>>

