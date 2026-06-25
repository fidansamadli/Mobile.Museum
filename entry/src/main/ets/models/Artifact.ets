import { Museum } from './Museum'

export type Artifact = Museum

export function toArtifact(relic: Museum): Artifact {
  return relic
}
