Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B13606A333
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=aqwH/nUO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPmE-0006tL-TK; Fri, 04 Dec 2026 04:40:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZPmB-0006sP-4l; Fri, 04 Dec 2026 04:40:23 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZPm8-0002ly-W6; Fri, 04 Dec 2026 04:40:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796377205; bh=yQwAkmB/IwTyie2aRel2oNin9bA1Wubgo7nXs6E5Rp4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=aqwH/nUOxQ9S17mKHGrGPnNM4HZEOxyEkPVOXosNUcb1/SLrE51ZpyAxNvSMMMMqW
 NXD3EI4+rHX6NZYNnP/fYsj/kFDfYez1Sj+hy2FHekaoqbA2nb2E8BoT3lsjoG0ex1
 6ErVO/JDk8MOBNLbucImEqruDB2jv8OECKafPIxE=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 7412F211FD;
 Fri, 04 Dec 2026 10:40:04 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 74EF721E6A04; Fri, 04 Dec 2026 10:40:16 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Eric Blake <eblake@redhat.com>
Cc: Guillaume Vincke <guillaume.vincke@ovhcloud.com>,
 qemu-devel@nongnu.org,  qemu-block@nongnu.org,  Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,  Kevin Wolf
 <kwolf@redhat.com>,  Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v4 1/2] nbd: Add an unstable query for the client state
In-Reply-To: <axG0_mTXRxdrQdtc@redhat.com> (Eric Blake's message of "Thu, 3
 Dec 2026 12:41:10 -0600")
References: <20261203122055.134148-1-guillaume.vincke@ovhcloud.com>
 <20261203122055.134148-2-guillaume.vincke@ovhcloud.com>
 <axG0_mTXRxdrQdtc@redhat.com>
Date: Fri, 04 Dec 2026 10:40:16 +0100
Message-ID: <87bj718jun.fsf@pond.sub.org>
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

Eric Blake <eblake@redhat.com> writes:

> On Thu, Dec 03, 2026 at 01:20:54PM +0100, Guillaume Vincke wrote:
>> At the moment, NBD client internals cannot be accessed. Therefore,
>> tests have to infer the client state from I/O results and wait with
>> sleeps, which is racy.
>> 
>> Add the x-debug-query-nbd-client QMP command that reports the state of
>> the client's connection and of its connector. Other fields will be
>> added when needed.
>> 
>> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
>> Acked-by: Markus Armbruster <armbru@redhat.com>
>> ---
>>  qapi/block-core.json    | 87 +++++++++++++++++++++++++++++++++++++++++
>>  include/block/nbd.h     |  4 ++
>>  block/nbd.c             | 84 +++++++++++++++++++++++++--------------
>>  nbd/client-connection.c | 22 +++++++++++
>>  4 files changed, 168 insertions(+), 29 deletions(-)
>> 
>
>> @@ -74,7 +69,7 @@ typedef struct BDRVNBDState {
>>       * reconnect_delay_timer.
>>       */
>>      QemuMutex requests_lock;
>> -    NBDClientState state;
>> +    NbdClientState state;
>
> Side effect of the QAPI enum naming rules. NBD is an acronym (Network
> Block Device) so I favor the all-caps where it is easy, but I'm not
> too fussed to see the mixed-case version. I don't know off-hand if the
> QAPI generator has a magic knob for listing well-known acronyms that
> should remain uppercase even when converting the rest of a name to the
> expected conventions of its usage

It doesn't.

>                                   (a quick 'git grep -i acronym
> scripts/qapi' had no hits); but I also see no reason why we would need
> to implement one just to prevent this change in case.

StudlyCaps has created so much pain in the QAPI generator that I'm more
than happy to spread it around some.  If you're bored, read commit
7b29353fdd93d062ff944785ef46fce4dd8d07c7.

    Consistently separating words by spaces became a general custom
    about the tenth century A.D., and lasted until about 1957, when
    FORTRAN abandoned the practice.
        -- Sun FORTRAN Reference Manual

> Reviewed-by: Eric Blake <eblake@redhat.com>

