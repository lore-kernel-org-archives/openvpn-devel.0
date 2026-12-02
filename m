Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59923606A33E
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TA9hoaCn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OaFgRyN4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EGbkgN7h;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=B+Q1tYI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4EtLaMkq5YkdX2d5h4VSRCdNwuPAs/so7QEZeuJdmWo=; b=TA9hoaCnaIsqnPjjGFxINLahs0
	BFNASEjSXxweEXBq641VMumdg9Is3QxrIhce49HaAvJTz5HTwbCm+7noRtVq/cQpK+Wg2uoP+l213
	03+NEqZni8D400DhTQ+eb3Z2cwWuJ86y4cAtOt4x+QTA9TWjSdhWbqVn+dzTnAyVWQwo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiWc-000000002DW-3cCW;
	Wed, 02 Dec 2026 11:29:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiWb-000000002DL-44Dd
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:29:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6QAqHc/lS++rIk1EU3rfHKVb6UgK4I+384EPT1el38U=; b=OaFgRyN4ek5Y6unm4TfGAKuCEZ
 qWSB3kHFL6wmBBmlSZtgxSnAbOV3+oNm9LpXJbMYGJNcbn8vZ+0vEoiY2OSwfX3yFpOgFfmV7iWSO
 2j0iQZ0mx6/AmnwPnX40D48sLjomj4jIwQHqco0zYf2ZphJOGennJrfB/ed6HGQA8BP8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6QAqHc/lS++rIk1EU3rfHKVb6UgK4I+384EPT1el38U=; b=EGbkgN7hoEq9y1PB7qofb7aDwq
 hKWAORw3+gvUpOehPhgIXcxDAEFFLKFAs58qU15i34eq/UGdgsWzAXyBjvnPd168nb9GljZVbqJqi
 3ODVzhRmnFl3m7bOPGhMWKTjc6deiB5FEBxkLaAYY3wyQnzbjaB+qykMGHJTSCGhmgJ0=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiWY-000000007RJ-3G5j for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:29:25 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso123389345e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796210956; x=1796815756; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6QAqHc/lS++rIk1EU3rfHKVb6UgK4I+384EPT1el38U=;
 b=B+Q1tYI+iBf82SwhRXW9gj1OwZ9ao3rH6RvFr6bSAc1Sx/p5EHC9v05D7TIsT7cQ4j
 pX0TBGCznvIAd33g2SLCfVBEGxDLccha4MsqujpGZF/yG46CWIJY0OPSAm4FJNpGdMR6
 ubFaPvITa9Vl3e7a/3u/lKzCnQ3vJ45xjECwjT+GsVDYxJqCk31oRmVcAujut/NeGXJn
 gK9lHIZszdWKR0j5KnkhcqfF4YYa2UgxnJ8chE4LaShk1u2C8iq7n6RvzXcjJ2TaczFR
 y3vQsYu3PMIGKnXsZ/TNtILxXrn49aDP3iomXxUh7TeWENbDl94+BZGwg3kNrUzmZkiK
 v0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796210956; x=1796815756;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6QAqHc/lS++rIk1EU3rfHKVb6UgK4I+384EPT1el38U=;
 b=jUCt4DcWrAI+85zx0HXPVE6WmUT69keF0i0QgzDwTD9aS7jfvgrW96afrahABiHxoc
 kguBvOAOp1cdDuR+rpKr/coP6OZn/pWGvKBvdk+IR0V/pFhbAOBQHltLYyPtwR7NjB4e
 ZDqTIcKiv4leylovdgn5ZQhBE3IChQgOs6zQZOGBfknV9zlldz6WplkBSTw+VTH1QGCc
 UYJc5diQ3oc2FBwniUtwy4AvrPRY6zsS4X3xMzQYDLuB6kqUr6TdYTVRUI+cCENHyc26
 RzXbnG+6h7ESLFSxLitflT70g06X5EXAuvWUMmxIRNj0BzrzjkOxaC7xxdYfmDm0e8P8
 E+jA==
X-Forwarded-Encrypted: i=1;
 AL+hErHWx3W65Ja8BgGxl4efLqlevdaZGkA914FmP3NprLpFmmDU8DbqnjU3EOcbpjrYeUOWPqkQUQE9EXc5oEq1@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+zf09RI4yZLCTLQ5es5p21ZSogYsUxnPfcTnUxJTEKm6aOLWUG
 u/fNC96cKlNDxCjdN4xf4QJfR+fZUi2IChnJMoK8D9u6jyu5mbLBAJAptHBxs5mcowaylLDVxND
 bMSlQlNEBWCy8jo9PxxxshYs/lD8toIFtVCVvWTG5FzrZw3JxnilGHa9Stxpeq5jqp9Vd2TCsnI
 Frkn8xIg==
X-Gm-Gg: AZFdTZfToYD7Tw3/6u0Oau4ZlL6fVNIHZsInOK24yscLOiKfV2HtPOSIMZttRABPmxt
 hZ+lEnHGL0qkLyH4RC+zRAhi0lPRw9GNnCYedxrbI22CLSXfsRWXIcTqFLtOA/nhZNCtWmmQ1LG
 sdjdz01KrHbIkiPKk90Z7IE50P7WLGWBaSjmZR+XAuVPmi061Q2k1xgNQGyN0GaqtlBkrIcssZR
 836w5BgPXr/z//Ob53C7scAFWtscmFH0dAn+wo8Hv2NyDQKGmpU8imZ3kjMni+TObtGZMYkzKbb
 7qKGVL5YQIiDF997laMnoIz2YzFpe+6isFycAHHPPeOdemOAHTWLcOKbx9WKDK5rx0uxzd6xFHu
 z/qKjzfaEkUynErG/W1xTugg8vITfSpIKD0oryp5sCnqQAFxsMzHwd/3q00lIqGNMHp2YgShUvT
 2RRyRyKZFZ37hiQHrl/NRxDJ3uzemY2i14hgshWKqoyJAZu0yVQ+y7WyDPr5BfaIfI+w6m+83WT
 Gwxdm9tBXSMRrM8uPkF27T9BIo0cgs8+kkA5RF1HDtZ0lxnOl/lPPGeMYRtXHgRJQxJFJk68IcB
 WfXrLQzq+HIONj0pE4GTMtI/kGqL2b2QngWdJ9oh2Dl0sqJn5UJaIxqE4Dx41SzsQvtQuXnDTZd
 9wky0/eijVuErambU0QAEzyFbiB6DtAoEjEJqtDN08NDsynCdyE6tnuBYuURbv5e3RreUae7imG
 2CliN09djGPTm6zYU=
X-Received: by 2002:a05:600c:a085:b0:49f:e8bf:8f9b with SMTP id
 5b1f17b1804b1-4bb887ca0dfmr833336195e9.4.1796210955907; 
 Wed, 02 Dec 2026 03:29:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884c3063sm1033840345e9.15.2026.12.02.03.29.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:29:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:29:14 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
X-Gerrit-Change-Number: 2389
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2389?usp=email>
X-Gerrit-Commit: dfbe10566e0197ee8bc43dbd615363294dd51037
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 11:29:14 +0000
In-Reply-To: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
References: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjA1OTkwMDAwLkkyNGQzZTgwMTgyZTQxMjFiM2Q4NGMzYmRjMDdkMzE3MmY4NzJkYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5c48bee394b719879e61fa3f6297a20c4ae90e37-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYiWY-000000007RJ-3G5j
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Add cast to
 BN_num_bytes return value for AWS-LC
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7438413624916712181=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7438413624916712181==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qbee11B9YC8="; charset=UTF-8

--qbee11B9YC8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Max Fillinger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Max Fillinger=2E ( h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail )

Change subjec=
t: Add cast to BN_num_bytes return value for AWS-LC
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2

(1 co=
mment)

File src/openvpn/ssl_verify_openssl=2Ec:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2389/comment/6feb4452_0d7bdeb4?usp=3Demail :
PS1, Line 6=
5:          * int in OpenSSL and unsigend int in AWS-LC=2E The return value=
 of
Typo: "unsigned"=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2389?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
Gerrit-Change-Number: 2389=

Gerrit-PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@m=
ax-fillinger=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Comment-Date: Wed, 02 Dec 2026 11:29:14 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: Yes

--qbee11B9YC8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Max Fillinger=2E </p>
<p>R=C4=83zvan Co=
jocaru has posted comments on this change by Max Fillinger=2E</p><p>Patch s=
et 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2p=
x; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail">View C=
hange</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_verify_openssl=
=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389/comment/6feb4452_0d7bdeb4?usp=3Dem=
ail">Patch Set #1, Line 65:</a> <code style=3D"font-family:monospace,monosp=
ace">         * int in OpenSSL and unsigend int in AWS-LC=2E The return val=
ue of</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">Typo: &quot;unsigned&quot;=2E</p></li></ul></li></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=
=3Demail">change 2389</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2389?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2389 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru=
 &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Max Fillinger &lt;max@max-filli=
nger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Comment-Date: Wed, 02 Dec 2026 11:29:14 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--qbee11B9YC8=--


--===============7438413624916712181==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7438413624916712181==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7438413624916712181==--

