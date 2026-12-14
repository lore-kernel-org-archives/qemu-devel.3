Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD51606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=ShdsfGuU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczzK-0005hp-6w; Mon, 14 Dec 2026 01:56:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xczzG-0005h7-PX
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:56:43 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xczzC-00047B-MK
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:56:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797231369; bh=Reyk16sHJK+7JGNgrCuckR1gla1Rl+GaumxNekmQCng=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=ShdsfGuUuoOUgTi1bJfnlk1Q4GOUeFQSD+iU/4ZoonjXKCejdAf0VxEsUjyQs+juq
 njMbfTiWFB90vBOvfTPKki/q66bVoOFY3BSomg/AnMjGcnKS8rU9/b56QygL/BmWAs
 dR8bcpZ3/BUh7hq1kfQtZguLW8069j09mu9Kc5C4=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 4BCD81FF6F;
 Mon, 14 Dec 2026 07:56:09 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id E363821E6A04; Mon, 14 Dec 2026 07:56:24 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Elizabeth Ashurov <eashurov@redhat.com>
Cc: qemu-devel@nongnu.org,  kkostiuk@redhat.com,  michael.roth@amd.com,
 dholler@redhat.com,  fdeutsch@redhat.com,  yvugenfi@redhat.com,
 kramdoss@redhat.com,  fmatousc@redhat.com
Subject: Re: [PATCH v6 1/2] qga: Add guest-get-driver-packages command for
 Windows
In-Reply-To: <20261213142148.3153232-2-eashurov@redhat.com> (Elizabeth
 Ashurov's message of "Sun, 13 Dec 2026 16:21:47 +0200")
References: <20261213142148.3153232-1-eashurov@redhat.com>
 <20261213142148.3153232-2-eashurov@redhat.com>
Date: Mon, 14 Dec 2026 07:56:24 +0100
Message-ID: <87o6ao73l3.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Elizabeth Ashurov <eashurov@redhat.com> writes:

> Add a new guest-get-driver-packages command that returns out-of-box
> driver packages from the Windows Driver Store, enumerated via the
> DISM API (DismGetDrivers).  Each entry includes the published INF
> name, original INF name, version, provider, driver date, and class.
>
> Load DismApi.dll dynamically with LoadLibraryExW so that its absence
> does not prevent qemu-ga from starting.  Initialize DISM lazily once
> per QGA process and open a separate online DISM session for each
> command invocation, with process cleanup registered through
> ga_command_state_add.
>
> Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>

[...]

> diff --git a/qga/qapi-schema.json b/qga/qapi-schema.json
> index de42dfe77d..cb46dc58cd 100644
> --- a/qga/qapi-schema.json
> +++ b/qga/qapi-schema.json
> @@ -1541,6 +1541,42 @@
>    'returns': ['GuestDeviceInfo'],
>    'if': 'CONFIG_WIN32' }
>  
> +##
> +# @GuestDriverPackage:
> +#     An out-of-box driver package installed in the guest
> +#     (a driver package not originally included in the Windows image).
> +#
> +# @published-name: published INF name
> +#
> +# @original-name: base name of the original INF file
> +#
> +# @version: four-part version from the package INF DriverVer entry
> +#
> +# @vendor: package provider from the INF metadata
> +#
> +# @date: package driver date, in nanoseconds since the epoch, with
> +#     the date represented as midnight UTC

What do you mean by "with the date represented as midnight UTC"?

Worth spelling out when exactly the epoch was?  We do that two out of
four times before the patch.

> +#
> +# @class: driver class from the INF metadata
> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'GuestDriverPackage',
> +  'data': { 'published-name': 'str', '*original-name': 'str',
> +            'version': 'str', '*vendor': 'str', '*date': 'int',
> +            '*class': 'str' },
> +  'if': 'CONFIG_WIN32' }
> +
> +##
> +# @guest-get-driver-packages:
> +#     Retrieve out-of-box driver packages installed in the guest.
> +#
> +# Since: 12.0
> +##
> +{ 'command': 'guest-get-driver-packages',
> +  'returns': ['GuestDriverPackage'],
> +  'if': 'CONFIG_WIN32' }
> +
>  ##
>  # @GuestAuthorizedKeys:
>  #

