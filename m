Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C69606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TXNd4rmT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC4J-0006Ka-9Y; Wed, 09 Dec 2026 02:26:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3l-000619-Qk
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3i-00040P-3z
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801150;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ERRreswYP3qD4CYCLZ1309DgSAxkzLdvMjk9DZ+R4i4=;
 b=TXNd4rmTWCNYUwU+DWB7y53ipuRs0EaLOi3nUBXGuEFe6uQ+FPFJNe07/yV85OschSTH2y
 fyvw/LGuHWV6AQIOFZZ48dHWaYqCWB0Z+d4l/3+olmbFd4iBv4D2MMYP1V/e3VpHZ1P3fF
 2J1bH2pM4GYpOrdeQwhlZW91mzWgeIg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-608-9TWYFwaDNMGdRKvR8fhgSg-1; Wed,
 9 Dec 2026 07:25:45 +0000
X-MC-Unique: 9TWYFwaDNMGdRKvR8fhgSg-1
X-Mimecast-MFC-AGG-ID: 9TWYFwaDNMGdRKvR8fhgSg_1796801144
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 47A08193DE3C; Wed,  9 Dec 2026 07:25:44 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8F9D4B9E; Wed,  9 Dec 2026 07:25:43 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 16/16] tests/functional: test the netdev-user-hostfwd
 QMP commands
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-16-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-16-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108679.1222164.1258310024996108785.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3767;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ztyy4ehDlWvGGG4Vtv4iXweJI+Bb37r2pLQi/43wjZI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJD3naSdn1LuWmxIoyp4G7/7RLuvvfBmb9jK
 Xms7tMyFs2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQwAKCRDa6OEJdZac
 5ebCD/9Dp8rZ+kTOgP15IPxOmG3Kld4hzEBrmm3I2pEq5IfPd2EAvVl4HSUjIHZhBjnKn1/Q872
 Z+cqhKsEuXGRSJ1m0UJYVZkisOPcGNej1UjKHuPcr3Oeg6O8XicOeScmIdD38TLU6147ALzWIqS
 QC/1CetVlitTD/gjXgFZMAepnSu/FQPkKSkzkIMIqkGL42cc34k/MFoV9sniLRF9GFcq5OnhNqd
 udFxttM3OTgTE7r4McInnJiOOTPdqCx1DqfQkQSOSBytreqqod+Mg1//+Mi3+Zid0frK14wnczc
 NgdEoQWdxiBSZu2TTFlZQrcRJj2M2IfsBhbDwGp6KjJboqE4JICnfFbK1cGWGG5TIRHHRwVWzx/
 ZDiIpMB4cneJDCsbRh02aYQW00EQjYGQE0bbjArLFU2gK0IAuYY13oLFVi1RQKZgkQDHxZP4RZW
 dVu+kv0mRibcb9jsDeQTVbdd8F2hbtaBb1YmLg+4ggHuwTTWixSjg3/IyC8ZGipZ4WnPXnEZ7G6
 HHx2zX6pTjaqvCmvkmFqhj4bMSddRxUiI1M05dX04VT+RSoAutw2awBNUFpa9ekrkjT3QoU4Xnd
 P7XLzN4dZvBOOYI7fnf0oBtFWxCx9I/OPb3z+sxx6f4cjbv2EYAnUNHhEnWYlv8xuZbchNrDRmz
 SyOiE9UGrFg5K4w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Check that query-netdev-user-hostfwd reports the host forwarding rules
> from the command line with the effective host port, that rules can be
> added and removed with netdev-user-hostfwd-add and
> netdev-user-hostfwd-remove, and that invalid rules and netdev ids are
> rejected.
> 
> Also cover reading back a kernel-assigned port while other rules
> exist, UDP rules added at run time, querying all user netdevs, Unix
> socket rules (duplicate paths, leftover and stale sockets, regular
> files), and HMP hostfwd_add/hostfwd_remove including an empty host
> port.
> 
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> Message-ID: <20261204-adrianf-netdev-user-hostfwd-v1-16-4b4c3b50290f@siemens.com>
> ---
>  MAINTAINERS                                        |   1 +
>  tests/functional/generic/meson.build               |   1 +
>  .../functional/generic/test_netdev_user_hostfwd.py | 521 +++++++++++++++++++++
>  3 files changed, 523 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc438988..74439b7f6f82 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3866,6 +3866,7 @@ M: Samuel Thibault <samuel.thibault@ens-lyon.org>
>  S: Maintained
>  F: net/slirp.c
>  F: include/net/slirp.h
> +F: tests/functional/generic/test_netdev_user_hostfwd.py
>  T: git https://people.debian.org/~sthibault/qemu.git slirp
>  
>  Stats
> diff --git a/tests/functional/generic/meson.build b/tests/functional/generic/meson.build
> index c94105c62e2c..ebd92db51bb6 100644
> --- a/tests/functional/generic/meson.build
> +++ b/tests/functional/generic/meson.build
> @@ -5,6 +5,7 @@ tests_generic_system = [
>    'info_usernet',
>    'linters',
>    'monitor_hotplug',
> +  'netdev_user_hostfwd',
>    'version',
>    'vnc',
>  ]
> diff --git a/tests/functional/generic/test_netdev_user_hostfwd.py b/tests/functional/generic/test_netdev_user_hostfwd.py
> new file mode 100755
> index 000000000000..12321329eaeb
> --- /dev/null
> +++ b/tests/functional/generic/test_netdev_user_hostfwd.py
> @@ -0,0 +1,521 @@
> +#!/usr/bin/env python3
> +#
> +# Test the user mode network host forwarding QMP commands
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +import json
> +import os
> +import socket
> +
> +from qemu.machine.machine import VMLaunchFailure
> +from qemu.qmp import QMPError
> +
> +from qemu_test import QemuSystemTest
> +from qemu_test.config import BUILD_DIR
> +from qemu_test.ports import Ports
> +
> +
> +class NetdevUserHostFwd(QemuSystemTest):
> +
> +    def setUp(self):
> +        super().setUp()
> +        self.require_netdev('user')
> +        self.set_machine('none')
> +
> +    def query(self, netdev_id='vnet'):
> +        res = self.vm.cmd('query-netdev-user-hostfwd', id=netdev_id)
> +        self.assertEqual(len(res), 1)
> +        self.assertEqual(res[0]['id'], netdev_id)
> +        return res[0]['hostfwd']
> +
> +    def query_assigned(self):
> +        with (BUILD_DIR / 'meson-info/intro-dependencies.json').open() as deps:
> +            version = next(dep['version'] for dep in json.load(deps)
> +                           if dep['name'] == 'slirp')
> +        try:
> +            return self.query()
> +        except QMPError as err:
> +            if tuple(map(int, version.split('.')[:2])) >= (4, 9):
> +                raise
> +            self.assertIn('Could not determine the assigned host port',
> +                          str(err))
> +            return None

ugh.. rather than parsing the log build details you should pass an
argument from the build-system.

Or just skip the test if it reports "this libslirp cannot report.."
error.

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


