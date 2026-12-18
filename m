Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC180606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DKOOhqm1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVqw-0004fP-1d; Fri, 18 Dec 2026 06:10:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVqt-0004dF-Nz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVqr-0005SI-Iq
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592215;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U96PtapvwUr6KXIpjMaInaAS4VkUPFT5rjYxktsYJrc=;
 b=DKOOhqm1JXqWDYTAPMJCGyxjBVePD6xU2CKB5Wv2cPd4KWETWd/RDZ4rk4sRHXaGD8JfaK
 +uQqWrdEwLFYgemIt2nqT0mFtcYQFS8A2wiQd0tcZKudhHOU4l2Wd21dbAMCsRGzU9Aanf
 Wh5ixiJPuY0xHggTyAi+R25llBI7+pg=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-386-BW13KwPrM-2DkdeCrFWefQ-1; Fri,
 18 Dec 2026 11:10:10 +0000
X-MC-Unique: BW13KwPrM-2DkdeCrFWefQ-1
X-Mimecast-MFC-AGG-ID: BW13KwPrM-2DkdeCrFWefQ_1797592209
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B7A181800366; Fri, 18 Dec 2026 11:10:08 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E95E71956086; Fri, 18 Dec 2026 11:10:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 04/16] net/slirp: add slirp_find() and use it in
 slirp_lookup()
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-4-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-4-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220022.1359500.17705605558428799070.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=579;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=GiA9fq5+5Gix6dTCnV/ys5B5FEmyBYT3JXBPXBATnTY=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSKv/9BUK8D+xxI3sFiV7DGRdBn1VUqjRBWa
 oHZmluylhGJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUigAKCRDa6OEJdZac
 5cPaD/4tR9GXgZMNAI46cW0H9TTf1MlG1LX6KJl96ayTrcZcSAmH/ddFuzzAmtFMjKsI9cN2Tk8
 GRepLfwg8X0jDhXwVJeYboR7e56TQrBGr2x2ANZjMPK86LrzFW/DKtBo8q1d9duHeQvzEkqq6rT
 gC76Sg4HyQl49UINOmBITYctzp9XtsBa4SMpaAx2v+48sq3H7GeO67UT2j5+qkYvf4/T1XxYMNc
 TdeO2OPEIXuafKYdFpJr5VCpIOkyjMRI8AsFMi6dhFBkqkMGhaUUGoHlOd8+YQNOinKiqLGTxhu
 JDEMqF+LtSZg24yc+5VBZUk/tgTW3ONoT5hmBpA2GP5RE0EvKw63eBt8mFvwZpOCYjN/cSfjd8H
 nw0mfPUZorxyee7xFDFGKPXwO9ggd4x+RvaKrxOUwQ4ks2SLlmevWVZd4n4AO1Lfs/3lCmgnGMu
 qwQa0SWmEZbOKIfx9qTa+NmN77ZD/bMovP5BvxcQUZFQkyQs9KQbfefOQhk5M1SRcRrq2RdmCq/
 9s7bo+rFmw+FFpTq6vri8UEbZwu2vF/tTNQ+2rRUrhaGtl79t8bGcuHU1JxW4AaoPyPHlqo6vSC
 nx7SM+1cEsgWxv9QwO4gkdWK/VEw3nzseL5iXoASjGpLvHPysgZm+WygRIBNb/Pcd5Xa9q9FDkU
 oFu1kWtz5vmj9dQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:51:33 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> Add slirp_find(), which looks up a user mode network backend by netdev
> id and reports errors through the Error API, and use it in the HMP
> helper slirp_lookup(). It will also be used by the QMP commands for
> host forwarding rules, so that HMP and QMP share the lookup and its
> error messages. The HMP output is unchanged.
> 
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


