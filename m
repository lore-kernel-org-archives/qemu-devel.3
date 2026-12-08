Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E8A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MW3G0MHI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q7GwFwdj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb3jg-0005VJ-Q5; Tue, 08 Dec 2026 17:32:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb3j4-0005SC-Vk
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:32:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb3iy-0001xq-W2
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:31:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796769109;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=PsVKa7BYDlbhXFncPK+OD5rQt0hlfkJSM3GTBh/H+5c=;
 b=MW3G0MHISne+H9IpIrPSQ1w9R1RDjVDMVUnLYOvZBjA4sM5/ENrdwjwJMAXBVZxWrApba8
 nzm0psHqtki0C3vHqO9RAOldBOqX+HZa7fCp+T1FF9PH9PO4fPiUnyWnFjgU2MmnjBEqsK
 kyWAKYVobMW/KYKr0Mr3xmJ1Pr/oqng=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-308-7gg_vtYPNqekEizV7ivHIA-1; Tue, 8 Dec 2026 22:31:47 +0000
X-MC-Unique: 7gg_vtYPNqekEizV7ivHIA-1
X-Mimecast-MFC-AGG-ID: 7gg_vtYPNqekEizV7ivHIA_1796769106
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4c42d1a8d38so203054f8f.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796769106; x=1797373906; darn=nongnu.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PsVKa7BYDlbhXFncPK+OD5rQt0hlfkJSM3GTBh/H+5c=;
 b=Q7GwFwdjO4xdvZHqLEUvx1IeRapadkMSXcKfgTl7kJuD7rs3k1AgDZyl0WzlxZK8ey
 3JXYDoQdxqPohDscpHbWuzg7sb0wfQyBKxk9GPX0T2b9haggjQT2/gTTBGHZgykM6B/+
 2VOgh8AN8T2kZ3PNpwA8iiGK1whrlkjg4paahkjA+LNmWtE02bCXFZr2AshNEjURwOmP
 SBUe+/QiADe6IGwD1nycpwFR6RgRjtHO+Z7/jBsGDOouwy5XFH0RrGPWqyFyfVQ7cOry
 5YXTduf4b6yXJfWUsWfp3V+DqG/73tAAqp3kzf2rwYfWJcphPA03M3EM0fM51C1i6A9R
 QvJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796769106; x=1797373906;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PsVKa7BYDlbhXFncPK+OD5rQt0hlfkJSM3GTBh/H+5c=;
 b=2C7Y6lWZTQ1ayh9nHrd8LltUrIQD27tMG5Np2qlBvbfspGgyexlCm9bXOTDSa3fbSK
 U9JiRg0X7UrYWL6m9OT9ubr+huHw3udkFmnqiNAyEHWaIyziUpG/iwLjvCWMWl/XZiHE
 uzF41FCvaEgfkXTIOYq1kliRAAPBp/wFOOlxtedn1JTqfbnk8/4NQEhvtIG3PCC1ITuV
 uoE3bRADl5b/vf4tLZuxy8PpLEhf9oPRCxTeRzdQlifhQgUnjwR7Pu+nnKtP+kmi5WbV
 Ptzwd/jYcizVnWHauaoV3qx2aHtJcy5Vyxnl1/ZUBVLcoXgmiOcfTgyqCP6mvLhmaXRz
 j73w==
X-Gm-Message-State: AB4q+uHQo3LjuP/37uXENSeahUfupzDpEYOviKirF2Oq4WqLVenRmN6G
 ujq7cvOdxtGQyhB+s6LVB+EeIz5oAstXdU8aL6NNoMMhjKr0Td7h0DNHYZ+ilrIrCY61iExeWbD
 6yezGL8/suCIo/tiYPysH1OT/E2OWg61ruR1RRPGTlNc/ClsJ+FbPnq+tgtZ7ArtP7zawWsmIKf
 FN2L+KxZltb2V2zvK88xuQozKxbndC6s6ZKQ==
X-Gm-Gg: AZFdTZcZSOZwAsWJadgt8hZN0902GRq9Njtsjpwk+00/O0+fodoi7bJZ9lp+kuDEfBT
 yJaN2UUYJ2EiWwRgY3ORfrnFuB9SYuXzvpARDhTKE/yYSVTWfBDns07eUUUxXhux6wMY/kHDR3T
 j0A/DWlh2lcjdSj8csDZ0rOUJaBZ3GMLE75WenAMSxO584VzjFjXgezLYI7ts7IxZb/EtyrXNsI
 CFN4k3FF9axqO9wNhPsjcn1nLSX76qlygD65y7vmuppVB7nVG6Wq/3TF/ZGB1d79gLJtVypvC9t
 ceqDC/JuI97NoMPYNIAXEqGnuugQJxO72336DBudVV+fvMt8xAPKuTBcTZI+NcQY7woaNkDp+fI
 YXY4C8iJxG2dQwd3wSfiQZpKERHkUT2IQbyZ9yMPn
X-Received: by 2002:a05:6000:4552:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4e040bf7489mr960012f8f.7.1796769105721; 
 Tue, 08 Dec 2026 14:31:45 -0800 (PST)
X-Received: by 2002:a05:6000:4552:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4e040bf7489mr959977f8f.7.1796769105146; 
 Tue, 08 Dec 2026 14:31:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671715sm1624385f8f.27.2026.12.08.14.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:31:43 -0800 (PST)
Date: Tue, 8 Dec 2026 17:31:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Kangjie Xu <kangjie.xu@linux.alibaba.com>
Subject: [PATCH 0/2] vhost-net: synchronize vq started state with guest
Message-ID: <cover.1796767683.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes two ways that vhost vq processing can get out of sync with vq
enable state:

- vq address is 0, vhost considers address 0 special
  (it's actually only special for legacy) and fails to
  start/stop vhost
- starting vhost on one vq fails, we exit on error stopping
  all vqs

The result can range from vqs not processing as they should to
vhost poking at stale memory it was not supposed to access.

To fix:
- only handle 0 specially for legacy
- only stop the failed vq
    
Fixes: CVE-2026-137688

Michael S. Tsirkin (2):
  vhost: only consider address 0 special for legacy
  vhost-net: fix vhost net start failure handling

 hw/net/vhost_net.c | 17 +++++++----------
 hw/virtio/vhost.c  |  6 ++++--
 2 files changed, 11 insertions(+), 12 deletions(-)

-- 
MST


