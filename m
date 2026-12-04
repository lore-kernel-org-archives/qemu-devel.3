Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2F1606A337
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aTzXbmJV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRwv-0005DB-6b; Fri, 04 Dec 2026 06:59:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZRws-0005BJ-Th
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:59:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZRwr-0006ze-3b
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:59:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796385571;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=aO6D1h+icY/2VmkDyPUtFmfxw+7hXTg5F6a16AmXZp4=;
 b=aTzXbmJVafJvyVoiCM/vVsAM8VIPpEqovIHTaeCVpaHmdCH19n9otW1cRQC/IihQuSxx64
 KVseiXMRv8wiqb6Qag8OZNAtrEu8R+Ns0IjA+3MgnwSrXx21FrEGm0O2S6HP3iR12jM/eS
 2OiYpxNrhMTAUSlQJtzpGA9U2QJOMik=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-213-sMc2RIZtNNm2PS5ZBdl58Q-1; Fri,
 4 Dec 2026 11:59:27 +0000
X-MC-Unique: sMc2RIZtNNm2PS5ZBdl58Q-1
X-Mimecast-MFC-AGG-ID: sMc2RIZtNNm2PS5ZBdl58Q_1796385565
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E7952191BF3F; Fri,  4 Dec 2026 11:59:23 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AFD0B1954231; Fri,  4 Dec 2026 11:59:16 +0000 (UTC)
Date: Fri, 4 Dec 2026 11:59:13 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Christian Quante <christian@quante.one>
Cc: qemu-devel@nongnu.org, kraxel@redhat.com, balaton@eik.bme.hu,
 mst@redhat.com, pbonzini@redhat.com, peterx@redhat.com,
 philmd@oss.qualcomm.com, kwolf@redhat.com, jsnow@redhat.com,
 hreitz@redhat.com, farosas@suse.de, lvivier@redhat.com,
 marcandre.lureau@redhat.com, odaki@rsg.ci.i.u-tokyo.ac.jp,
 richard.henderson@linaro.org, mjt@tls.msk.ru, qemu-block@nongnu.org,
 qemu-stable@nongnu.org
Subject: Re: Withdrawal of my pending patches (written with AI assistance)
Message-ID: <axKrEZKEWjN7ny92@redhat.com>
References: <20261116162123.8527-1-christian@quante.one>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261116162123.8527-1-christian@quante.one>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

First thanks for being open about the accidental mistake with
the contributions.

FYI, with a pull request sent for merge today, QEMU's AI policy
is being changed (loosened) to some extent:

  https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01259.html

Once that merges, the updated policy text will show up on QEMU's
online docs as a new LLM usage section linked from 

  https://www.qemu.org/docs/master/devel/index.html

I've not looked the specific patches you've mention below, but
those which are short bug fixes may well now fall under the
permitted scope if you wish to continue contributing to QEMU.

With regards,
Daniel

On Mon, Nov 16, 2026 at 05:21:23PM +0100, Christian Quante wrote:
> Hi all,
> 
> I recently learned that QEMU does not accept contributions that include
> AI-generated content (docs/devel/code-provenance.rst, in place since
> June 2025).  I did not know this when I sent my patches.  The code,
> the commit messages and my mails on this list were drafted with
> Anthropic's Claude; I reviewed, corrected and tested them.
> 
> I apologize for this.  My aim was to make QEMU better at running old
> operating systems and software, not to be disrespectful or to waste
> your time.
> 
> I withdraw these pending submissions:
> 
> - hw/display/cirrus_vga: fix four BitBLT bugs seen with old guest
>   drivers (5 patches)
>   https://lore.kernel.org/qemu-devel/20261018050643.9288-1-christian@quante.one/
> - hw/input/pckbd: raise the keyboard irq for 0xd2 also while disabled
>   https://lore.kernel.org/qemu-devel/20261018051715.12267-1-christian@quante.one/
> - system/memory: keep coalesced MMIO zones when RAM is mapped over them
>   (v1 and v2)
>   https://lore.kernel.org/qemu-devel/20261018051813.12379-1-christian@quante.one/
>   https://lore.kernel.org/qemu-devel/20261027093223.129015-1-christian@quante.one/
> 
> Zoltan and Philippe, I am sorry that I cannot follow up on your
> reviews of these patches.
> 
> The following patches were made the same way and are already merged,
> some of them also in stable releases:
> 
> - hw/block/fdc: do not claim a diskette that is not there (2 patches,
>   since 11.1.0)
>   https://lore.kernel.org/qemu-devel/20260714164031.60551-1-christian@quante.one/
> - hw/input/ps2: answer unknown mouse commands with a resend (2 patches;
>   the first one also in the stable releases since 11.1.2, 11.0.5 and
>   10.0.14)
>   https://lore.kernel.org/qemu-devel/20260825075127.34876-1-christian@quante.one/
> - tests/qtest/fdc-test: give each test case its own instance (3 patches)
>   https://lore.kernel.org/qemu-devel/20260822104329.42121-1-christian@quante.one/
> - hw/block/fdc: account for read and write requests
>   https://lore.kernel.org/qemu-devel/20260824114216.231916-1-christian@quante.one/
> - tests/qtest/fdc-test: check block accounting of non-DMA reads
>   https://lore.kernel.org/qemu-devel/20261011081433.73397-1-christian@quante.one/
> - ui/dbus: send a Scanout before the first Update of a new surface
>   (2 patches)
>   https://lore.kernel.org/qemu-devel/20261022134335.12241-1-christian@quante.one/
> 
> The same applies to my Tested-by for "target/i386: Update cc_op for
> SAHF" and the issues #3959 and #3971.
> 
> Whether you keep or revert the merged patches is your decision; I will
> not object to a revert.  Now that I know the policy, I will of course
> respect it.
> 
> Regards,
> Christian Quante
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


