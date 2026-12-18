Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE4A606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=Z3mfQqjA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZ1Y-0001ZG-MD; Fri, 18 Dec 2026 09:33:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xeZ1T-0001X6-3O; Fri, 18 Dec 2026 09:33:27 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xeZ1Q-0001ss-RZ; Fri, 18 Dec 2026 09:33:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=LtzrMumK3rd5QlA5QsSbganC9qc9o9Ei8Q1N8NogQ/U=; b=Z3mfQqjAmc8wtTRXk5uoIClBAK
 rSaexAAM0H0+hQQ60sc0J36RsEn8nC/9cucVUbHN7zZLXbOvt6b3QZE+Bii0XQ7mHgLLthEWsrsyf
 IWnPEug9N3//z2Am8VIfvZe9cvloDUcaJW+j2QjZedrfl3wRqd+WzUMDOG3BzWsvgCZ/lXDP0oW22
 ZkSEVnEGXcNPVbYaGD7bjFawwIImJ1GMNQ2k8JHSfGORn7dq6O5MLOLtJ4T/Z9JcxDKQ6DM2L5xX5
 0Buf5Fwmy8mheischY1YLGvYIlas3Gv9+cDDizu/H/t1CD1aAujzVsm+0O5pJ8pIQxDpe9Zc/4skT
 2KEgNsFpj4VZNKmIFh94zBcpGgvGHmqJr8ra9tiQtXf2cohHhduMVHrX/xYuEp6ZujCUXydn4RMp+
 ZkO0YgZGwbY/lbcr5DLNH0aZ+VWAycJbl9ZFFotpULRfONkCc8m6eAv9A0GJ0y5xbrIa+FsgRwSfA
 zFCKh0cGAJcnbwIXpB4kOQNRxz6o84TbHOYc0h3hkmM6n8zeS2yBslln3/AlWSDCYJOLnjhnfhkz/
 1EwBvXdf6qsDQzwThFWQvx1Z5Fs361YjluSF5IiNCdl6XGtiFYVOvnaN8sD5W7y9OIQsbmsNk5ep9
 1yI1lxpAOS0yGM0AJrP3Qf3cBTOS2SYQ0u701qzng=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, Michael Tokarev <mjt@tls.msk.ru>
Cc: Greg Kurz <groug@kaod.org>, Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?B?TWFyYy1BbmRyw6k=?= Lureau <marcandre.lureau@redhat.com>,
 Daniel =?UTF-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
Subject: Re: [PATCH 0/7] 9pfs: hardening against export root escape
 (CVE-2026-93834)
Date: Fri, 18 Dec 2026 15:33:16 +0100
Message-ID: <5154009.31r3eYUQgx@weasel>
In-Reply-To: <60e1280d-d65b-45ef-bda6-6752327a1085@tls.msk.ru>
References: <cover.1795447869.git.qemu_oss@crudebyte.com>
 <60e1280d-d65b-45ef-bda6-6752327a1085@tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, 18 December 2026 14:45:25 CET Michael Tokarev wrote:
> On 11/23/26 18:31, Christian Schoenebeck wrote:
> > CVE-2026-93834 (fixed by fe9e30899ff) allowed guests to escape from
> > 9p server's export root. Due to that severe impact, it is therefore
> > worth hardening the 9p server at relevant, affected code locations.
> > 
> > Core patches of this series are the following 2 patches:
> >   - Patch 1 hardens local_open_nofollow(), the most vulnerable place in 9p
> >   
> >     server for this, as this function does the actual element-wise path
> >     walk
> >     and openat() calls. Key change of this patch is to longer trust the
> >     passed
> >     path. The path is instead copied right at the beginning of the
> >     function to
> >     retain an immutable string so that nobody could pull the rug under our
> >     feet
> >     while we are then validating the path string upon that immutable path
> >     string, and the function would now abort QEMU process on any illegal
> >     path,
> >     not expected at this point, as it means server state is already
> >     corrupted.
> >   
> >   - Patch 6 adds a sanity check exactly at those locations in the 9p local
> >   
> >     backend, where a manipulated path would manifest into real filesystem
> >     action. This new sanity check verifies the V9fsPath object, and again
> >     aborts the QEMU process loudly in this case, for the same reason
> >     described above.> 
> > Furthermore this series adds a new 9p test suite
> > tests/unit/test-9p-internals.c, which checks expected behaviour of
> > specific 9p server internal functions.> 
> > Christian Schoenebeck (7):
> >    hw/9pfs: local_open_nofollow(): abort on illegal FID path components
> >    hw/9pfs: move struct LocalData into 9p-local.h
> >    meson: move 9pfs-util selection to toplevel meson file
> >    tests/unit: add forktest.h, a forked-child run-and-verify helper
> >    tests/unit: add test-9p-internals.c
> >    hw/9pfs: local: abort on corrupt V9fsPath objects
> >    tests/9p-internals: test 9p's local_path_sanity_check() function
> 
> Should this patchset, or some subset thereof, be picked up for the
> stable qemu series?
> 
> fe9e30899ff (CVE-2026-93834 fix) were picked up for 10.0.x and
> 11.1.x series.
> 
> To me it feels like it should, but I'm not sure if it should be
> whole patchset or a subset.

I deliberately did not send any of these patches to qemu-stable for now, 
because they are not exactly fixes, but hardening patches.

Suggestion from side: let's leave them on master for a while, just to be sure 
they won't break anything. If not, I'll get back to you at a later point for 
you to cherry-pick only two of these patches; exactly the two hardening ones 
(patches 1 and 6, the rest are tests only).

/Christian



