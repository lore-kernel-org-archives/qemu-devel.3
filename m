Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996F7606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T8X2Y88U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKD-00016X-6J; Sat, 19 Dec 2026 08:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuJv-00014P-D1
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuJs-0008Ij-Sq
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:17:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686271;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=gQ4VrkAlnyP1fRJguPmro17UksKDfkBdtEXWvyaPqLo=;
 b=T8X2Y88UwMHMOZsCPqc+1wUa7d+jb0pz0MCoOjmhsRBm5cqzpcfYIpxCWA3zdf1N3V6Ryy
 T5avzM2n1Cv2whI1cePcK/tdlV7O5f2RTVFCdODYcKEni8CTSMQP5Mnb7qk1PhVZwf9XFQ
 Glu6vXOdvYirO09hNF25/NjqUHheAnk=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-510-80BK4C9ANsKXkrq_wIXvHg-1; Sat,
 19 Dec 2026 13:17:49 +0000
X-MC-Unique: 80BK4C9ANsKXkrq_wIXvHg-1
X-Mimecast-MFC-AGG-ID: 80BK4C9ANsKXkrq_wIXvHg_1797686267
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A6F4F1800473; Sat, 19 Dec 2026 13:17:47 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A01D618004F9; Sat, 19 Dec 2026 13:17:46 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 00/23] ui: vdagent stream/migration hardening and vnc
 clipboard fixes
Date: Sat, 19 Dec 2026 17:17:35 +0400
Message-Id: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4asM/9qAiWg1V5EupjracRElsVIQ7
 y7q8i2+tyNJVEnwtCPKpknnAE82I3RfDqMY7eEJLneVdbY0W8+jhNU0zLUr8uJVMyMjLFEG/d+
 n9v10+n0m6daL4zhOLqu1nmsAAAA=
X-Change-ID: 20261215-vdagent-9aa8230378aa
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Alexey Zhuchkov <zer0divisi1@gmail.com>, 
 Dr Philip O'Malley <pomalley@aware-soft.com>, 
 Fiona Ebner <f.ebner@proxmox.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2743;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=kR6QKt4Mt2bpdUfYndlXN3kr+62lxpg4wyydN+pUuxU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2wZrq6jbvxhZw9aOjQnw5QfXPKvn1S/AXG
 oGkC1WcyZyJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5fprD/9b8IHP56LVd9UGls5AilXFWtShClNwStCKJ5BEvlsCA7nqrwhLfyWSDe5TKaBpLp6Tr1w
 7E8U08o/OmRgod/Cg77OurqenAt7CV4RQCMxRhifA3W6mY6Bx0hFLeIKsWB8gtl7IcGPMb/EhUU
 pnZ/OAsjp1ZyxK5A6b486XL/NO+FJ9bgUuHG3yW7hC05LOVRtjYiFrb6oxXpZ7mFuk1GRcatROR
 0/Uw/4pHpcH7rQEAczZAlt2o+YAs19G+ZMPLpQm3aNR1NsO5pTKddvXQBvyLRjqGZQ1W05Vuf5z
 YpxwdrQgQwSASfMIEbZYfn870f+L1cTHNibyhUShFA6NBzS15Oy5s8NNHEJ0cFCnxaTTdPxlfIv
 Lg+HnvqS3RBVwVLG6vq32qJIcEWJEsNQ/fmApRhJDyHtt8zfIxmm+vn1eghleq10jhxXMB5Ywj9
 jv8MYKgHzABpeSAMe9KGUuvvuWneAthJyncJIq4fujCEsevG3yjRO8NNYCO9ix3y3lMby2RcFBG
 wMqTUElA139+dhxC5qX8riY17mro2Fk/mLWbp9DRgf/96zTybueenjEenbILuY+zfHt9ydj/83q
 VZ76PnRUvKPnP5a19wEPJ90tg/2WULT/7cm8KHwymIXTsLa9yEs54xubluUW8xSEDP6L4HGx+xn
 v4uYshiS0foJZjg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Alexey Zhuchkov reported a vulnerability in the reading side of the
vdagent stream which can lead to OOB heap-write (CVE-2026-152196).
During debugging, I found a related issue on migration
(CVE-2026-152805), Philip O'Malley a clipboard UAF (CVE-2026-154336),
and Fiona Ebner a related leak.

This series fixes those issues (first patches could be backported), and
then strengthens the code in general: bound the guest-controlled
allocations, close the port on rejected message, migration lifecycle
fixes, sync mouse and clipboard handlers on capability re-announcement.

The last 3 patches are adding "max-clipboard" option to overcome the
current 1Mb vdagent message size limitation, and related vdagent
workaround.

Manually tested with Fedora guest.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
Fiona Ebner (1):
      ui/vnc: unref clipboard info on disconnect

Marc-André Lureau (22):
      ui/vdagent: fix u32 overflow in chunk reassembly bounds check
      ui/vdagent: fix chunk buffer size after migration
      ui/vnc-clipboard: clear stale info when its owner unregisters
      ui/vdagent: limit recv message size
      ui/vdagent: limit chunk size
      ui/vdagent: unregister vmstate on chardev finalize
      ui/vdagent: reset message reassembly buffer on disconnect
      ui/vdagent: restore clipboard serial on migration
      ui/vdagent: drop stale handlers on capability re-announcement
      ui/vdagent: avoid self-reconnect on serial reset
      ui/vdagent: avoid overflow in the send buffer limit check
      ui/vdagent: check clipboard message size before allocating
      ui/vdagent: avoid memcpy from NULL on empty clipboard
      ui/vdagent: don't flush pending clipboard with missing data
      ui/vdagent: use unsigned format specifiers for message size
      ui/vdagent: factor out mouse and clipboard state updates
      ui/vdagent: update mouse and clipboard state on load
      ui/vdagent: release receive buffers before load
      ui/vdagent: leave room for a pending clipboard message in outbuf
      ui/vdagent: avoid moving the whole output buffer on each write
      ui/vdagent: add max-clipboard option
      ui/vdagent: accept guest clipboard data up to max-clipboard

 chardev/char.c     |   3 +
 qapi/char.json     |   7 +-
 ui/vdagent.c       | 394 ++++++++++++++++++++++++++++++++++++++++++++++-------
 ui/vnc-clipboard.c |  17 +++
 ui/vnc.c           |   2 +-
 ui/vnc.h           |   1 +
 6 files changed, 371 insertions(+), 53 deletions(-)
---
base-commit: 8f17e9d5e5eda7e997345d467141bf22bbb40f23
change-id: 20261215-vdagent-9aa8230378aa

Best regards,
--  
Marc-André Lureau <marcandre.lureau@redhat.com>


