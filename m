Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36792606A32F
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=mVwG7Lea
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdZX-0001ZL-En; Thu, 10 Dec 2026 07:48:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbdYb-0000ui-2H; Thu, 10 Dec 2026 07:47:35 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbdYY-00013g-D1; Thu, 10 Dec 2026 07:47:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796906830; bh=xuvX+pvUBN1NlU016M0GlBsICvgg5yUWc1oBtCYvX2E=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=mVwG7Lea2TrznYzGsHIqK7Im85/waImcLryhovKcajLE/cFkowCcRL4xCcVnNwvrt
 nw6BLCWweNRtSJ2JtVC/lWf9uLHUK7UtWd4ob2F8IK4Oi0s5es7zvv8rg7FKH9usDU
 wZaySPnviHKHTdDRrtK216exBTjq3r3SCgbvFJCc=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 33D3D1FF3A;
 Thu, 10 Dec 2026 13:47:10 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 8BBC321E6A04; Thu, 10 Dec 2026 13:47:24 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  peter.maydell@linaro.org,
 eric.auger@redhat.com,  eric.auger.pro@gmail.com,
 richard.henderson@linaro.org,  pbonzini@redhat.com,
 philmd@oss.qualcomm.com,  eblake@redhat.com,  zhao1.liu@intel.com,
 cohuck@redhat.com,  skolothumtho@nvidia.com,  mbawa@redhat.com,
 shaju.abraham@nutanix.com,  jsnow@redhat.com,  crosa@redhat.com,
 kvm@vger.kernel.org
Subject: Re: [RFC PATCH v5 19/21] qmp: add query-cpu-props-info command
In-Reply-To: <20261208153936.1773531-20-khushit.shah@nutanix.com> (Khushit
 Shah's message of "Tue, 8 Dec 2026 15:39:34 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-20-khushit.shah@nutanix.com>
Date: Thu, 10 Dec 2026 13:47:24 +0100
Message-ID: <87o6atfgkj.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Khushit Shah <khushit.shah@nutanix.com> writes:

> Introduce the 'query-cpu-props-info' QMP command. For each CPU model
> property, it reports the type (boolean or number) and the set of values
> supported under the active accelerator, host and machine state.

This is an introspection interface.  I'd like to understand how it
relates to existing introspection interfaces like QAPI/QMP and QOM
introspection.  Statement, not a question for you.  Questions are
further down :)

> This helps the management stack to discover which values are supported
> for a given CPU property. This is especially important for non-boolean
> properties, where knowing that the host has value 'x' does not
> inherently reveal the full range of valid values supported on the host.
> For example, an Arm host with CTR_EL0.L1Ip=3 (PIPT) also allows 2
> (VIPT) but a host with CTR_EL0.L1Ip=2 does not allow CTR_EL0.L1Ip=3
> for a guest. Note that the returned values are per-property only, not
> every valid combinations of the property values are supported. For
> example, on x86, vmx=off and VMX sub-features like vmx-mbec=on is not a
> valid combination, and on Arm, something like SVE=off and some SVE
> related ZFR0 fields being non-zero is not valid.

To make sense of this, I had to refer back to the cover letter, which
has example output for the new command:

        {
            "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
            "supported-values": [
                { "min": 2, "max": 2 },
                { "min": 1, "max": 1 },
                { "min": 0, "max": 0 }
            ],
            "type": "number"
        },
        {
            "name": "sve",
            "supported-values": [ true, false ],
            "type": "boolean"
        }

Please consider repeating the example in the commit message or even the
QAPI schema.

The example doesn't show the exact command invocation.  Peeking ahead, I
see the command doesn't take arguments.  The commit message says it
reports "for each CPU model property".  The QAPI schema doc comment is a
bit more verbose:

    # Return information about the CPU model properties.  For each
    # property it reports the values supported under the active
    # accelerator, host and machine state.
    #
    # The supported values are relative to current CPU and machine state,
    # changing CPU options or machine options will affect the supported
    # values.

What is the "current CPU"?  QMP has no concept of a current CPU.  What
if the machine has more than one?  What if it has different ones?  How
would I get information on all of them?

> For numerical properties, the supported values are expressed as a list
> of inclusive {min, max} ranges. For boolean properties, they are
> represented as a list of true/false values.

Further up, you justified the command: "This helps the management stack
to discover which values are supported for a given CPU property", and
also clarified that supported means "supported under the active
accelerator, host and machine state."

But then you wrote that "the returned values are per-property only, not
every valid combinations of the property values are supported".  So, you
can't actually discover which values *are* supported in the current
state, but only which values *may be*.  Now, this may still satisfy the
needs of management applications.  To be reasonably confident it does,
we need to understand them.  Can you give me *concrete* use cases?

Once I understand the problem this command solves, I will review its
QAPI schema.

> The command and its return types (CpuPropertyType, CpuPropertyInfo and
> friends) are defined in qapi/machine.json rather than an Arm-specific
> schema, since the concept applies to other targets (e.g. x86, RISC-V)
> too. Targets that do not implement it return an error.
> (The following commit implements the command for Arm KVM.)
>
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>

