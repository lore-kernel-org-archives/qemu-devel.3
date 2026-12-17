Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89F1606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YagrZ0eY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhBeV3lK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8vn-0000nU-NT; Thu, 17 Dec 2026 05:41:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe8vi-0000n2-EP
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:41:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe8vg-0004Xv-9s
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:41:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797504102;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=AEL9Z+y+Z6WqgflqHDJqkGb1EwOFiMbXxoFzTN0RSDE=;
 b=YagrZ0eYC+UW95TzS8Ca6WuotS1tFS1cAXAjj+qDQbHz41BPYa6wG+Jb3MN1L81T2g+qpj
 k/hRKymZ4Kzy22ce5FcLQ6v9qpvc2WkIElKfZmyEcEfA435gPGvovmiD+vmWLn7sHy5Jnn
 WqNCg50B+qj+BCYlIhpvx/tjt09s+AY=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-sYCv5mEUOHmayS-tmIZGLg-1; Thu, 17 Dec 2026 10:41:41 +0000
X-MC-Unique: sYCv5mEUOHmayS-tmIZGLg-1
X-Mimecast-MFC-AGG-ID: sYCv5mEUOHmayS-tmIZGLg_1797504100
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bc0a182ed9so7209965e9.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797504100; x=1798108900; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AEL9Z+y+Z6WqgflqHDJqkGb1EwOFiMbXxoFzTN0RSDE=;
 b=FhBeV3lKNR0p11267Vu1xXHm2soqVtlV9WYYtDKP30eG+wYbPNlh1jwLS0Z3o14h7V
 usgRxu4LsBijaEeYW0YZV4Q6aE8yxo505PC77Bq7dpMwhbHsnDji/JO7weHGsi1C9FIJ
 ypo0+AD7jU/YHfpKPoB9k1yzilg547BZ334X9CHCkmQSvUxmo0uu1UbuYbisTHFcB0A9
 Z9zRttB1RVmPhbd7x/BdlN8D940r1uTFx4y1dqNl7GbKa4LzY4mc5QtP4uia/ZEvd+Md
 CaZKnwyLS68+FAevKCtaQyx4B35eJFwyHI8N9+nwRjcWvjB4+KA2ft/Hy70ZHUwtlXQh
 Utnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504100; x=1798108900;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AEL9Z+y+Z6WqgflqHDJqkGb1EwOFiMbXxoFzTN0RSDE=;
 b=tSSBF300VMuSPv62oh3oLc7hNcXGYifqnHnvKC7BDiTZVIjwTxdnpdUzmSbxkL9nLQ
 DatdomRoGLgICp7ca7CAY2GOq4h/W2z8Thgr7M9/V6nA5vW2xj03xWeLgpaPaYC0KNH4
 gQOLigrRkT/0I/kNgxmWtDUeIFeFHfTq+3Oae4qLJJrMVbIdP6U9TUn7TnFiLPdJ9N4Z
 ooyFARjWI4VnGtA/zZsFDrhyCNdr+2E7Ge+tVke63mQ0m/7cAbchpBCoi3D9UNKWUZ+y
 D972jV3zISF73yt9pJ9jCgV9xWMQBO3n2Uasixq0y/hu7+tPJjqasjHc1Aw1sh4QMman
 1S0A==
X-Gm-Message-State: AB4q+uHBqlPwBr7SBno/FaiDZEieNRvKL42nNT9XpPpCaPW1SPKdcTQV
 C3OrmKRiFmK9pyGYyGgt5smg7yDml++9Z6vEdYek/QgeUiFVjzbj02V9euxPxpNCe9GppKM7Ou3
 Ca36kYQGHLsrFtMknRzabMLV3fQSWdPXyGD8p5dm9VwRcELIQDtm6dvb/
X-Gm-Gg: AZFdTZece45nXQ+gRY/ohDlqLemLw9O4xbxbfnK6tht9uW5/f9T++CPuSO0WIhg7YBd
 AfeQVzYe/QwkAmvTIiBCqw4ZdPWtKQ3mRSeN3XrFMTl8EEvt7vUo/WAqbd0qmD4Ddo5xtX/xkaG
 ib8tVOHglg9rhdt0/MlJnZIJ76PdrReZRXEdcVXopZAEe16tchKRdc3ooBpKMThgizG+aY018ef
 mVgWi+IY15dicx73AcQmc8MCbx3mRcOXxjgzTkVIf8eMc4dxdTG85sAEmYrw5pjcU0L1bKh6CPx
 kkmTyf0JK7vYik8m2PZWeKNzpqyP4cL6CT3b1BMePZUb+Yq529h1lsbeTjT77gCBf2eEjWA045G
 rfFxl9KGG3lTE1+pT1DhQf7EHIMFDDPLzMnFaqCWUc0t1IPtpqwrX
X-Received: by 2002:a05:600c:46ce:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bd9e0bb84dmr28341895e9.17.1797504099722; 
 Thu, 17 Dec 2026 02:41:39 -0800 (PST)
X-Received: by 2002:a05:600c:46ce:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bd9e0bb84dmr28341525e9.17.1797504099218; 
 Thu, 17 Dec 2026 02:41:39 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm166537915e9.7.2026.12.17.02.41.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:41:38 -0800 (PST)
Date: Thu, 17 Dec 2026 05:41:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>,
 Peter Xu <peterx@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject, self-reset via
 MemRentrancyGuard
Message-ID: <20261217053850-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
 <20261216111728-mutt-send-email-mst@kernel.org>
 <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
 <20261217053225-mutt-send-email-mst@kernel.org>
 <CAFEAcA_DPV=26dMXRnBfyS0ErAKnRs-uy3HJ4u21zHSxJ38BfA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA_DPV=26dMXRnBfyS0ErAKnRs-uy3HJ4u21zHSxJ38BfA@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:37:21AM +0000, Peter Maydell wrote:
> On Thu, 17 Dec 2026 at 10:33, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Thu, Dec 17, 2026 at 10:30:51AM +0000, Peter Maydell wrote:
> > > On Wed, 16 Dec 2026 at 16:21, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > > But how then do we use this to fix virtio reset without breaking pci config cap?
> > > >
> > > >
> > > > virtio PCI config cap can be a memory write through ECAM and doing reset
> > > > through that is fine.
> > >
> > > But the virtio device itself isn't expected to do that write, is it?
> > > The reentrancy guards only trigger if something further up the
> > > callstack was already inside the device.
> 
> > CPU writes into config cap and that writes into BAR.
> 
> You're going to have to point me at some specific code: I don't
> know what exactly the PCI config cap is or how it's implemented.
> 
> -- PMM


Apologies.
This thingy:
virtio_write_config:
    if (proxy->config_cap &&
        ranges_overlap(address, len, proxy->config_cap + offsetof(struct virtio_pci_cfg_cap,
                                                                  pci_cfg_data),
                       sizeof cfg->pci_cfg_data)) {
        uint32_t off;
        uint32_t caplen;

        cfg = (void *)(proxy->pci_dev.config + proxy->config_cap);
        off = le32_to_cpu(cfg->cap.offset);
        caplen = le32_to_cpu(cfg->cap.length);

        if (caplen == 1 || caplen == 2 || caplen == 4) {
            assert(caplen <= sizeof cfg->pci_cfg_data);
            virtio_address_space_write(proxy, off, cfg->pci_cfg_data, caplen);
        }
    }

and similarly:
virtio_read_config

        if (caplen == 1 || caplen == 2 || caplen == 4) {
            assert(caplen <= sizeof cfg->pci_cfg_data);
            virtio_address_space_read(proxy, off, cfg->pci_cfg_data, caplen);
        }


so we can have:
ecam->config read/write->address space read/write

and it's valid.

-- 
MST

