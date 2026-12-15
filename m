Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53163606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHKWCdyL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUqP-00082C-DB; Tue, 15 Dec 2026 10:53:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdUqN-0007zK-KE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:53:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdUqK-0004r6-Ul
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:53:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797350011;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ViQJaThTaSEceN6ffpf8DU8u+vSk6y71cEtIMyqT3e8=;
 b=NHKWCdyLJ53zZBa2JQaTl2rhg1y5tqT/0I5yYolFLOvb2/KPJe1Jxah804I8NO+Ha3wBdv
 BR7+R0IRwH9GMpA8RGkeCJYKODVCf9nNY1sVzXUq2gvkNFnXbi1aKY+b1SJ+EPEER+0xdF
 foUx89i9JiOM1WdfbZwLCn9kdQxyLx0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-605-CE9dq0vVOsaDR4bpWzrtbw-1; Tue,
 15 Dec 2026 15:53:26 +0000
X-MC-Unique: CE9dq0vVOsaDR4bpWzrtbw-1
X-Mimecast-MFC-AGG-ID: CE9dq0vVOsaDR4bpWzrtbw_1797350005
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0B724180044F; Tue, 15 Dec 2026 15:53:25 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.12])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EE0BA1956086; Tue, 15 Dec 2026 15:53:20 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:53:18 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, stefanha@redhat.com,
 mst@redhat.com, cohuck@redhat.com, rjones@redhat.com,
 afishman@redhat.com, atolani@redhat.com,
 manos.pitsidianakis@linaro.org, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 09/10] virtio-blk-test: Test long-serial property
Message-ID: <ayFibn3h05rrjSvE@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-10-kwolf@redhat.com>
 <5c3f115c-1fbe-4e4a-87e4-2dcef7f5d270@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5c3f115c-1fbe-4e4a-87e4-2dcef7f5d270@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.2026 um 07:17 hat Christian Borntraeger geschrieben:
> Am 14.12.26 um 23:35 schrieb Kevin Wolf:
> > Add test cases for long serials: Check that the full serial is
> > accessible with VIRTIO_BLK_F_EXT_GET_ID enabled, that it has to be read
> > in full (short buffers are an error), and that an error is returned and
> > the buffer cleared without the feature flag.
> > 
> > AI-used-for: tests
> > Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> > ---
> >   tests/qtest/virtio-blk-test.c | 24 ++++++++++++++++++++++++
> >   1 file changed, 24 insertions(+)
> > 
> > diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
> > index c1e0a73c839..db54a8853f9 100644
> > --- a/tests/qtest/virtio-blk-test.c
> > +++ b/tests/qtest/virtio-blk-test.c
> > @@ -922,6 +922,30 @@ static const VirtioBlkGetIdTest get_id_tests[] = {
> >           .id_type = VIRTIO_BLK_ID_SERIAL + 42,
> >           .buf_len = 25,
> >           .expected_status = VIRTIO_BLK_S_UNSUPP,
> > +    }, {
> > +        .name = "get_id/ext_serial_long",
> > +        .device_opts = "long-serial=on,serial=012345678901234567890123456789",
> > +        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
> > +        .buf_len = 35,
> > +        .expected_string = "012345678901234567890123456789",
> > +        .expected_zeros = 1,
> > +        .expected_config_len = 30,
> 
> We now support 255 bytes?
> Shouldnt we test that length as well?

Good point. I'll squash in the hunk below.

I'd also love to test error cases (like 256 bytes), but libqos isn't
made for that, so I left those out for now.

Kevin

diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
index 1f3a9d35e2a..540df81a75b 100644
--- a/tests/qtest/virtio-blk-test.c
+++ b/tests/qtest/virtio-blk-test.c
@@ -930,6 +930,30 @@ static const VirtioBlkGetIdTest get_id_tests[] = {
         .expected_string = "012345678901234567890123456789",
         .expected_zeros = 1,
         .expected_config_len = 30,
+    }, {
+        .name = "get_id/ext_serial_long_255",
+        .device_opts = "long-serial=on,serial="
+                       "0123456789abcdef0123456789abcdef" /* 32 */
+                       "0123456789abcdef0123456789abcdef" /* 64 */
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcdef" /* 128 */
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcde", /* 255 */
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .buf_len = 300,
+        .expected_string =
+                       "0123456789abcdef0123456789abcdef" /* 32 */
+                       "0123456789abcdef0123456789abcdef" /* 64 */
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcdef" /* 128 */
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcdef"
+                       "0123456789abcdef0123456789abcde", /* 255 */
+        .expected_zeros = 1,
+        .expected_config_len = 255,
     }, {
         /* Legacy GET_ID clears 20 bytes and returns IOERR */
         .name = "get_id/serial_long_no_ext",


