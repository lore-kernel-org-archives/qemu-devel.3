Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2200D606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUQSVZoU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3w-00060w-Eo; Wed, 09 Dec 2026 02:26:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3f-0005vh-W4
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3e-000400-ID
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801146;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6XFKdrxbd568fOCXSHyCiYtIP8vgcuk6EmJXO48eCBM=;
 b=cUQSVZoUfCySz6VXjT+XaAr9ze3GsCHBcECWni2nTrxZEMowu5yV6C6ght+y6r+Rbm0ssG
 4NalTWi8e3QM2pfy9GsViYYnW99sQgFQKeujouw79kiTrJ4/U2yvWjiDceO4mWw41uOmn3
 cMW1dr1WGbl/ghgzxzdGYciXutFhAzk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-501-NSqIIDpZNLiv0hCEAQkfdA-1; Wed,
 9 Dec 2026 07:25:39 +0000
X-MC-Unique: NSqIIDpZNLiv0hCEAQkfdA-1
X-Mimecast-MFC-AGG-ID: NSqIIDpZNLiv0hCEAQkfdA_1796801138
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5AF881977519; Wed,  9 Dec 2026 07:25:38 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7115B1956059; Wed,  9 Dec 2026 07:25:37 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 14/16] net/slirp: add netdev-user-hostfwd-remove QMP
 command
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-14-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-14-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108678.1222164.11556699440862754583.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=604;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=HLcQI0h3sSImR9qENRcpfiJG5q4wU3gSWzQViX9BB/c=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCbJ7HXwpmOVGODYfC97zwqkamEGmFUJruv
 9uYPs3Y1FOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5bJTEACKouHE64IL7dz5kUYTFAQXoU9Px3Kwa079J2HHjVBYYzij1fjHD01ODIRCvst5vypx9ro
 prgoAEDPPHz/Arb/JWfNfeAQXz6x9/hqRvmWGIB9R/J7StWaMpsa/fueklHQfuJRPsxx7CuW62t
 MdDf7b/VQ7uKWlV5fGZQeEO6T/ljix+osjgEQjC0OiayKVMSQplQLwPOYuQq/KvBaw2MwScoutZ
 StaHc7p/rBIcDCBy/DBAYArfyMMBIiYId90YfKFSzaIcANxW5mdvjtcJlwJn8oez9QjNejWccui
 SRWJMYYXWNP2vV62r8pPqxTkj0otEDDWmES5ZzxEa6zk0igvZOUBuHuWlkHH/jffgiaST3O5glM
 RI7+OOrh9WdQt5iRDS0aMrbsfo5WxVayGBnuEp8WDhAWrEqOGiFebgOwL5d4S4hipFkD+N25YtS
 tF0vDAyAC4uwdJ3MEAUaA+Gd056Hf4sAtzkCxZve+Gwd+51b3/pSztR/fIVBCi3O9uJaHpyfY5e
 OTaPUYZ4kLNLqPx+vEc4Ka9hg1Yntb6swO3tba1XxYzqrWgjHMq2/dnbdK8oGoupyUwmnUIHlge
 jpDtcadWr93LXAU6nNhsSygPi5wlFWT+uNfKJRrvT9uEeHeadFdoOPrxym7VDEk7bcOe0GtHnoM
 z9oUG6XogMmsGOA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 11:45:06 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> Add netdev-user-hostfwd-remove as a stable, structured QMP equivalent
> of the "hostfwd_remove" HMP command. It requires the netdev id, takes
> the host endpoint of the rule, as also returned by
> query-netdev-user-hostfwd, and reports failures as QMP errors.
> 
> Unlike "hostfwd_remove", it can also remove rules that listen on a Unix
> domain socket.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


